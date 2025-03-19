From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] buildRustPackage: restructure with lib.extendMkDerivation
Date: Wed, 19 Mar 2025 23:02:31 +0000
Message-ID: <391398.patch.6ab0afaea9e6@nixpkgs.nixlore.dev>
In-Reply-To: <391398@nixpkgs.nixlore.dev>
References: <391398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391398/commits/6ab0afaea9e6a065bd9adca03bc7d8075d9d6b26
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support fixed-point arguments with lib.extendMkDerivation

Postpone formatting for more concise diff.

(cherry picked from commit 7609cbad7cfbee711150ce754c51f6a2ca5fce28)
---
 .../rust/build-rust-package/default.nix       | 26 +++++++++++--------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index dc5563643c4a..6cdf0cf3ce6e 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -18,6 +18,18 @@
   windows,
 }:
 
+lib.extendMkDerivation {
+  constructDrv = stdenv.mkDerivation;
+
+  excludeDrvArgNames = [
+    "depsExtraArgs"
+    "cargoUpdateHook"
+    "cargoDeps"
+    "cargoLock"
+  ];
+
+  extendDrvArgs =
+    finalAttrs:
 {
   name ? "${args.pname}-${args.version}",
 
@@ -116,15 +128,7 @@ let
   target = stdenv.hostPlatform.rust.rustcTargetSpec;
   targetIsJSON = lib.hasSuffix ".json" target;
 in
-
-stdenv.mkDerivation (
-  (removeAttrs args [
-    "depsExtraArgs"
-    "cargoUpdateHook"
-    "cargoDeps"
-    "cargoLock"
-  ])
-  // lib.optionalAttrs (stdenv.hostPlatform.isDarwin && buildType == "debug") {
+  lib.optionalAttrs (stdenv.hostPlatform.isDarwin && buildType == "debug") {
     RUSTFLAGS = "-C split-debuginfo=packed " + (args.RUSTFLAGS or "");
   }
   // {
@@ -192,5 +196,5 @@ stdenv.mkDerivation (
       # default to Rust's platforms
       platforms = lib.intersectLists meta.platforms or lib.platforms.all rustc.targetPlatforms;
     };
-  }
-)
+  };
+}
