From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluez: 5.79 -> 5.80
Date: Sun, 23 Mar 2025 19:47:28 +0000
Message-ID: <392494.patch.ce2459e27ee7@nixpkgs.nixlore.dev>
In-Reply-To: <392494@nixpkgs.nixlore.dev>
References: <392494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392494/commits/ce2459e27ee76b07d3c57671bd3b02b2f15cb232
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluez/package.nix | 42 ++++++++++++-------------------
 1 file changed, 16 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
index b3892d9d80aa..f9d8d0cadba9 100644
--- a/pkgs/by-name/bl/bluez/package.nix
+++ b/pkgs/by-name/bl/bluez/package.nix
@@ -6,7 +6,6 @@
   docutils,
   ell,
   enableExperimental ? false,
-  fetchpatch,
   fetchurl,
   glib,
   json_c,
@@ -28,31 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bluez";
-  version = "5.79";
+  version = "5.80";
 
   src = fetchurl {
     url = "mirror://kernel/linux/bluetooth/bluez-${finalAttrs.version}.tar.xz";
-    hash = "sha256-QWSlMDqfcccPSMA/9gvjQjG1aNk6mtXnmSjTTmqg6oo=";
+    hash = "sha256-pNC8oymWkfBtW9l3O4VGOCBKUaUCbEKwrX8cbPFrRZo=";
   };
 
-  patches =
-    [
-      (fetchpatch {
-        name = "musl.patch";
-        url = "https://git.kernel.org/pub/scm/bluetooth/bluez.git/patch/?id=9d69dba21f1e46b34cdd8ae27fec11d0803907ee";
-        hash = "sha256-yMXPRPK8aT+luVoXNxx9zIa4c6E0BKYKS55DCfr8EQ0=";
-      })
-    ]
-    ++ lib.optional (stdenv.hostPlatform.isMusl && stdenv.hostPlatform.isx86_64)
-      # Disable one failing test with musl libc, also seen by alpine
-      # https://github.com/bluez/bluez/issues/726
-      (
-        fetchurl {
-          url = "https://git.alpinelinux.org/aports/plain/main/bluez/disable_aics_unit_testcases.patch?id=8e96f7faf01a45f0ad8449c1cd825db63a8dfd48";
-          hash = "sha256-1PJkipqBO3qxxOqRFQKfpWlne1kzTCgtnTFYI1cFQt4=";
-        }
-      );
-
   buildInputs = [
     alsa-lib
     dbus
@@ -87,12 +68,21 @@ stdenv.mkDerivation (finalAttrs: {
       # Disable some tests:
       # - test-mesh-crypto depends on the following kernel settings:
       #   CONFIG_CRYPTO_[USER|USER_API|USER_API_AEAD|USER_API_HASH|AES|CCM|AEAD|CMAC]
+      # - test-vcp is flaky (?), see:
+      #     - https://github.com/bluez/bluez/issues/683
+      #     - https://github.com/bluez/bluez/issues/726
       ''
-        if [[ ! -f unit/test-mesh-crypto.c ]]; then
-          echo "unit/test-mesh-crypto.c no longer exists"
-          false
-        fi
-        echo 'int main() { return 77; }' > unit/test-mesh-crypto.c
+        skipTest() {
+          if [[ ! -f unit/$1.c ]]; then
+            echo "unit/$1.c no longer exists"
+            false
+          fi
+
+          echo 'int main() { return 77; }' > unit/$1.c
+        }
+
+        skipTest test-mesh-crypto
+        skipTest test-vcp
       '';
 
   configureFlags = [
