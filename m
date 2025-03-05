From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keepassxc: 2.7.9 -> 2.7.10
Date: Wed, 05 Mar 2025 05:31:11 +0000
Message-ID: <387184.patch.c4e1ae0b2c59@nixpkgs.nixlore.dev>
In-Reply-To: <387184@nixpkgs.nixlore.dev>
References: <387184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387184/commits/c4e1ae0b2c59c0b100b2138ed48d52b23f6e35c2
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/keepassxc/default.nix | 26 ++++++++++----------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/misc/keepassxc/default.nix b/pkgs/applications/misc/keepassxc/default.nix
index e563e84a345d..4e0a53397944 100644
--- a/pkgs/applications/misc/keepassxc/default.nix
+++ b/pkgs/applications/misc/keepassxc/default.nix
@@ -2,13 +2,14 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   qttools,
 
+  apple-sdk_15,
   asciidoctor,
   botan3,
   curl,
+  darwinMinVersionHook,
   kio,
   libXi,
   libXtst,
@@ -44,13 +45,13 @@
 
 stdenv.mkDerivation rec {
   pname = "keepassxc";
-  version = "2.7.9";
+  version = "2.7.10";
 
   src = fetchFromGitHub {
     owner = "keepassxreboot";
     repo = "keepassxc";
     rev = version;
-    hash = "sha256-rnietdc8eDNTag0GaZ8VJb28JsKKD/qrQ0Gg6FMWpr0=";
+    hash = "sha256-FBoqCYNM/leN+w4aV0AJMx/G0bjHbI9KVWrnmq3NfaI=";
   };
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang (toString [
@@ -61,15 +62,7 @@ stdenv.mkDerivation rec {
 
   NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-rpath ${libargon2}/lib";
 
-  patches = [
-    ./darwin.patch
-
-    # https://github.com/keepassxreboot/keepassxc/issues/10391
-    (fetchpatch {
-      url = "https://github.com/keepassxreboot/keepassxc/commit/6a9ed210792ac60d9ed35cc702500e5ebbb95622.patch";
-      hash = "sha256-CyaVMfJ0O+5vgvmwI6rYbf0G7ryKFcLv3p4b/D6Pzw8=";
-    })
-  ];
+  patches = [ ./darwin.patch ];
 
   cmakeFlags =
     [
@@ -140,7 +133,14 @@ stdenv.mkDerivation rec {
       zlib
     ]
     ++ lib.optional (stdenv.hostPlatform.isDarwin && withKeePassTouchID) LocalAuthentication
-    ++ lib.optional stdenv.hostPlatform.isDarwin qtmacextras
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      qtmacextras
+
+      apple-sdk_15
+      # ScreenCaptureKit, required by livekit, is only available on 12.3 and up:
+      # https://developer.apple.com/documentation/screencapturekit
+      (darwinMinVersionHook "12.3")
+    ]
     ++ lib.optional stdenv.hostPlatform.isLinux libusb1
     ++ lib.optional withKeePassX11 qtx11extras;
 
