// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "SmadexAppLovinAdapter",
    platforms: [.iOS(.v12)],
    products: [
        .library(name: "SmadexAppLovinAdapter", targets: ["SmadexAppLovinAdapterTarget"])
    ],
    dependencies: [
        .package(url: "https://github.com/smadex/smadex-ios-sdk-spm.git", exact: "0.10.4"),
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package.git", exact: "13.7.0")
    ],
    targets: [
        .target(
            name: "SmadexAppLovinAdapterTarget",
            dependencies: [
                .target(name: "Smadex_AppLovin"),
                .product(name: "SmadexSDK", package: "smadex-ios-sdk-spm"),
                .product(name: "AppLovinSDK", package: "AppLovin-MAX-Swift-Package")
            ],
            path: "Sources"
        ),
        .binaryTarget(
            name: "Smadex_AppLovin",
            url: "https://downloads.smadex.com/public/Smadex-AppLovin-13.7.2.xcframework.zip",
            checksum: "affa0014c7eb49b405c1fa1de38c7563195ceb283c06a083f3733778df696237"
        )
    ]
)
