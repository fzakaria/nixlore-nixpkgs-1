From: "Philipp Jungkamp" <p.jungkamp@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libiec61850: Add mbedtls for TLS and R-GOOSE support
Date: Wed, 30 Apr 2025 14:48:13 +0000
Message-ID: <403075.patch.6b3a43b31c6a@nixpkgs.nixlore.dev>
In-Reply-To: <403075@nixpkgs.nixlore.dev>
References: <403075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403075/commits/6b3a43b31c6ac0e28918f9983efd96b4a294b744
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libiec61850/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libiec61850/package.nix b/pkgs/by-name/li/libiec61850/package.nix
index 004aafb1a784..48120a8eb2a7 100644
--- a/pkgs/by-name/li/libiec61850/package.nix
+++ b/pkgs/by-name/li/libiec61850/package.nix
@@ -1,9 +1,11 @@
 {
   cmake,
+  mbedtls,
   lib,
   stdenv,
   fetchFromGitHub,
   gitUpdater,
+  withTls ? !stdenv.hostPlatform.isDarwin,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -19,7 +21,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   separateDebugInfo = true;
 
+  cmakeFlags = lib.optionals withTls [
+    "-DCONFIG_USE_EXTERNAL_MBEDTLS_DYNLIB=ON"
+    "-DCONFIG_EXTERNAL_MBEDTLS_DYNLIB_PATH=${mbedtls}/lib"
+    "-DCONFIG_EXTERNAL_MBEDTLS_INCLUDE_PATH=${mbedtls}/include"
+  ];
+
   nativeBuildInputs = [ cmake ];
+  buildInputs = lib.optionals withTls [ mbedtls ];
 
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
@@ -27,7 +36,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Open-source library for the IEC 61850 protocols";
     homepage = "https://libiec61850.com/";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ stv0g pjungkamp ];
+    maintainers = with lib.maintainers; [
+      stv0g
+      pjungkamp
+    ];
     platforms = lib.platforms.unix;
   };
 })
