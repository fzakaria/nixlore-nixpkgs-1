From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.137.6 -> 0.141.2
Date: Wed, 19 Jun 2024 20:25:04 +0000
Message-ID: <317564.c2179416506@nixpkgs.nixlore.dev>
In-Reply-To: <317564@nixpkgs.nixlore.dev>
References: <317564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317564#issuecomment-2179416506
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage @jansol I would also  like to offer help packaging for Darwin once this is finalised.

Universal app bundles are distributed directly via Github - https://github.com/zed-industries/zed/releases - and I'd rather have "some" Zed, than have no Zed at all for `x86_64-darwin` and `aarch64-darwin` 🙇🏻 

The closer I got it to compile was with this patch on the `0.137.6` derivation (was looking into #320084):

```diff
diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 71482e5540f2..7e2cfd8be149 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -23,8 +23,43 @@
   darwin,
   makeFontsConf,
   vulkan-loader,
+  swift,
+  swiftpm,
 }:
-
+let
+  swiftDeps = {
+    client-sdk-swift = fetchFromGitHub {
+      owner = "livekit";
+      repo = "client-sdk-swift";
+      rev = "1.0.12";
+      hash = "sha256-lMj5zfI2cRh08rdPssAKcJrdzxkpJyoTc4oWvXKEIkI=";
+    };
+    promises = fetchFromGitHub {
+      owner = "google";
+      repo = "promises";
+      rev = "2.2.0";
+      hash = "sha256-YGvRInUdtbxePXuY6I2sv/iOSeN93n9rQwUnHo0qTAY=";
+    };
+    Specs = fetchFromGitHub {
+      owner = "webrtc-sdk";
+      repo = "Specs";
+      rev = "104.5112.17";
+      hash = "sha256-GX7AdcuDlH8IN3JxfOvk2BpXx0AymhrLDMT1OXSkJyk=";
+    };
+    swift-log = fetchFromGitHub {
+      owner = "apple";
+      repo = "swift-log";
+      rev = "1.5.2";
+      hash = "sha256-V6qp7O2IVCO+0hHMTUvhzWFiK8TT4oPGKpG+k9F003Q=";
+    };
+    swift-protobuf = fetchFromGitHub {
+      owner = "apple";
+      repo = "swift-protobuf";
+      rev = "1.22.1";
+      hash = "sha256-nn1XMM76Mv0pIDWS37+13BtsRm6YEwfoMElqWrGiLAM=";
+    };
+  };
+in
 rustPlatform.buildRustPackage rec {
   pname = "zed";
   version = "0.137.6";
@@ -37,6 +72,17 @@ rustPlatform.buildRustPackage rec {
     fetchSubmodules = true;
   };
 
+  postUnpack = lib.optionalString stdenv.isDarwin ''
+    pushd source
+    mkdir -p crates/live_kit_client/LiveKitClient/.build/checkouts
+    cp -r ${swiftDeps.client-sdk-swift} crates/live_kit_client/LiveKitClient/.build/checkouts/client-sdk-swift
+    cp -r ${swiftDeps.promises} crates/live_kit_client/LiveKitClient/.build/checkouts/promises
+    cp -r ${swiftDeps.Specs} crates/live_kit_client/LiveKitClient/.build/checkouts/Specs
+    cp -r ${swiftDeps.swift-log} crates/live_kit_client/LiveKitClient/.build/checkouts/swift-log
+    cp -r ${swiftDeps.swift-protobuf} crates/live_kit_client/LiveKitClient/.build/checkouts/swift-protobuf
+    popd
+  '';
+
   cargoLock = {
     lockFile = ./Cargo.lock;
     outputHashes = {
@@ -66,14 +112,23 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
-  nativeBuildInputs = [
-    copyDesktopItems
-    curl
-    perl
-    pkg-config
-    protobuf
-    rustPlatform.bindgenHook
-  ] ++ lib.optionals stdenv.isDarwin [ xcbuild.xcrun ];
+  nativeBuildInputs =
+    [
+      copyDesktopItems
+      curl
+      perl
+      pkg-config
+      protobuf
+      rustPlatform.bindgenHook
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      xcbuild.xcrun
+      swift
+      swiftpm
+    ];
+
+  dontUseSwiftpmBuild = true;
+  dontUseSwiftpmCheck = true;
 
   buildInputs =
     [
@@ -111,6 +166,12 @@ rustPlatform.buildRustPackage rec {
       ]
     );
 
+  NIX_CFLAGS_COMPILE = lib.optionals stdenv.isDarwin [
+    # disable modules, otherwise we get redeclaration errors between
+    # Libsystem and xpc lib
+    "-fno-modules"
+  ];
+
   buildFeatures = [ "gpui/runtime_shaders" ];
 
   env = {
@@ -151,7 +212,5 @@ rustPlatform.buildRustPackage rec {
     ];
     mainProgram = "zed";
     platforms = platforms.all;
-    # Currently broken on darwin: https://github.com/NixOS/nixpkgs/pull/303233#issuecomment-2048650618
-    broken = stdenv.isDarwin;
   };
 }
```

...but compiling fails as Swift can't find the `SwiftShims` library, and that's where I ran out of ideas.
