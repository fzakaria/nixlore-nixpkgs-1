From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umockdev: support libudev-zero
Date: Sun, 11 May 2025 08:22:07 +0000
Message-ID: <406111.patch.16baaec109ce@nixpkgs.nixlore.dev>
In-Reply-To: <406111@nixpkgs.nixlore.dev>
References: <406111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406111/commits/16baaec109ceaf46acca8161a6d9e36320f22185
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umockdev/package.nix | 33 ++++++++++++++++------------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/um/umockdev/package.nix b/pkgs/by-name/um/umockdev/package.nix
index 2c56857f401c..c47ad43b9bf9 100644
--- a/pkgs/by-name/um/umockdev/package.nix
+++ b/pkgs/by-name/um/umockdev/package.nix
@@ -15,9 +15,11 @@
   python3,
   replaceVars,
   systemdMinimal,
+  udev,
   usbutils,
   vala,
   which,
+  withSystemd ? lib.hasPrefix "systemd" udev.name,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -36,18 +38,21 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-LOzg6ONmuJtAcL508zicn3+iGspW2KU1fpbjDNjU9CY=";
   };
 
-  patches = [
-    # Hardcode absolute paths to libraries so that consumers
-    # do not need to set LD_LIBRARY_PATH themselves.
-    ./hardcode-paths.patch
-
-    # Replace references to udevadm with an absolute paths, so programs using
-    # umockdev will just work without having to provide it in their test environment
-    # $PATH.
-    (replaceVars ./substitute-udevadm.patch {
-      udevadm = "${systemdMinimal}/bin/udevadm";
-    })
-  ];
+  patches =
+    [
+      # Hardcode absolute paths to libraries so that consumers
+      # do not need to set LD_LIBRARY_PATH themselves.
+      ./hardcode-paths.patch
+    ]
+    ++ lib.optional withSystemd
+      # Replace references to udevadm with an absolute paths, so programs using
+      # umockdev will just work without having to provide it in their test environment
+      # $PATH.
+      (
+        replaceVars ./substitute-udevadm.patch {
+          udevadm = "${systemdMinimal}/bin/udevadm";
+        }
+      );
 
   nativeBuildInputs =
     [
@@ -65,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     glib
-    systemdMinimal
+    (if withSystemd then systemdMinimal else udev)
     libpcap
   ];
 
@@ -85,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dgtk_doc=true"
   ];
 
-  doCheck = true;
+  doCheck = withSystemd;
 
   postPatch = ''
     # Substitute the path to this derivation in the patch we apply.
