From: "annalee" <150648636+a-n-n-a-l-e-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swift: use default llvmPackages for clang
Date: Sun, 25 Feb 2024 08:42:10 +0000
Message-ID: <291312.patch.5d0f4d59bea9@nixpkgs.nixlore.dev>
In-Reply-To: <291312@nixpkgs.nixlore.dev>
References: <291312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291312/commits/5d0f4d59bea936def63081d6005a05c30ce31620
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/swift/default.nix     | 16 +---------------
 .../compilers/swift/foundation/default.nix       | 15 +++++++++++++++
 2 files changed, 16 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
index afb8ce39dcce..82c7159e8c1d 100644
--- a/pkgs/development/compilers/swift/default.nix
+++ b/pkgs/development/compilers/swift/default.nix
@@ -3,12 +3,11 @@
 , newScope
 , darwin
 , llvmPackages
-, llvmPackages_15
 , overrideCC
 }:
 
 let
-  swiftLlvmPackages = llvmPackages_15;
+  swiftLlvmPackages = llvmPackages;
 
   self = rec {
 
@@ -30,19 +29,6 @@ let
         swiftLlvmPackages.clang.override rec {
           libc = apple_sdk.Libsystem;
           bintools = pkgs.bintools.override { inherit libc; };
-          # Ensure that Swift’s internal clang uses the same libc++ and libc++abi as the
-          # default Darwin stdenv. Using the default libc++ avoids issues (such as crashes)
-          # that can happen when a Swift application dynamically links different versions
-          # of libc++ and libc++abi than libraries it links are using.
-          inherit (llvmPackages) libcxx;
-          extraPackages = [
-            llvmPackages.libcxxabi
-            # Use the compiler-rt associated with clang, but use the libc++abi from the stdenv
-            # to avoid linking against two different versions (for the same reasons as above).
-            (swiftLlvmPackages.compiler-rt.override {
-              inherit (llvmPackages) libcxxabi;
-            })
-          ];
         }
       else
         swiftLlvmPackages.clang;
diff --git a/pkgs/development/compilers/swift/foundation/default.nix b/pkgs/development/compilers/swift/foundation/default.nix
index b0da48c68a95..0d7cce9c89c0 100644
--- a/pkgs/development/compilers/swift/foundation/default.nix
+++ b/pkgs/development/compilers/swift/foundation/default.nix
@@ -31,6 +31,21 @@ in stdenv.mkDerivation {
       url = "https://github.com/apple/swift-corelibs-foundation/commit/47260803a108c6e0d639adcebeed3ac6a76e8bcd.patch";
       hash = "sha256-1JUSQW86IHKkBZqxvpk0P8zcSKntzOTNlMoGBfgeT4c=";
     })
+    # implicit int build fix. remove on next update
+    (fetchpatch {
+      url = "https://github.com/apple/swift-corelibs-foundation/commit/76058114e5f5b47e02dd4441a6389858bb599bd6.patch";
+      hash = "sha256-N/hdTGCWMz092xh3AI28v3b+zjQHRmsb1F/2Q2u/jik=";
+    })
+    # 1. xml const prototype fixes. remove on next update
+    (fetchpatch {
+      url = "https://github.com/apple/swift-corelibs-foundation/commit/5f3e896e522ff364780e6330df867e20e26269b4.patch";
+      hash = "sha256-AaBWSysNpZ7NV10RGD4TehZqE0k8Sn+TlhlGw1PiRdI=";
+    })
+    # 2. xml const prototype fixes. remove on next update
+    (fetchpatch {
+      url = "https://github.com/apple/swift-corelibs-foundation/commit/5ccd6095c5eb8eeae914d6d3b7a971ed63d19403.patch";
+      hash = "sha256-/p7nzEkIMZAOM9dSKC0bx5WKQokNVZ+CGjiBUiCBYWg=";
+    })
   ];
 
   outputs = [ "out" "dev" ];
