From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lvm2: build without udev when it is not from systemd
Date: Fri, 09 May 2025 11:56:08 +0000
Message-ID: <405551.patch.6e2e9d7d00ee@nixpkgs.nixlore.dev>
In-Reply-To: <405551@nixpkgs.nixlore.dev>
References: <405551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405551/commits/6e2e9d7d00ee620df99e4974914efa27e5a2d944
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/lvm2/common.nix | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/linux/lvm2/common.nix b/pkgs/os-specific/linux/lvm2/common.nix
index 9da06cc09236..eacfb7fde9a8 100644
--- a/pkgs/os-specific/linux/lvm2/common.nix
+++ b/pkgs/os-specific/linux/lvm2/common.nix
@@ -11,7 +11,7 @@
   replaceVars,
   enableCmdlib ? false,
   enableDmeventd ? false,
-  udevSupport ? !stdenv.hostPlatform.isStatic,
+  udevSupport ? (!stdenv.hostPlatform.isStatic && udev.passthru.features.withSystemd),
   udev,
   onlyLib ? stdenv.hostPlatform.isStatic,
   # Otherwise we have a infinity recursion during static compilation
@@ -181,14 +181,17 @@ stdenv.mkDerivation rec {
     moveToOutput lib/libdevmapper.so $lib
   '';
 
-  passthru.tests = {
-    installer = nixosTests.installer.lvm;
-    lvm2 = recurseIntoAttrs nixosTests.lvm2;
-
-    # https://github.com/NixOS/nixpkgs/issues/369732
-    lvm2-fhs-env = buildFHSEnv {
-      name = "lvm2-fhs-env-test";
-      targetPkgs = p: [ p.lvm2 ];
+  passthru = {
+    features = { inherit (udev.passthru.features) withSystemd; };
+    tests = {
+      installer = nixosTests.installer.lvm;
+      lvm2 = recurseIntoAttrs nixosTests.lvm2;
+
+      # https://github.com/NixOS/nixpkgs/issues/369732
+      lvm2-fhs-env = buildFHSEnv {
+        name = "lvm2-fhs-env-test";
+        targetPkgs = p: [ p.lvm2 ];
+      };
     };
   };
 
