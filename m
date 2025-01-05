From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libfreefare: fix build
Date: Sun, 05 Jan 2025 13:04:03 +0000
Message-ID: <371124.patch.9d7637b40f61@nixpkgs.nixlore.dev>
In-Reply-To: <371124@nixpkgs.nixlore.dev>
References: <371124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371124/commits/9d7637b40f6192a13d0ab22dfe64d77547989e36
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfreefare/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libfreefare/package.nix b/pkgs/by-name/li/libfreefare/package.nix
index adebc1934bb3..8aa06f577a95 100644
--- a/pkgs/by-name/li/libfreefare/package.nix
+++ b/pkgs/by-name/li/libfreefare/package.nix
@@ -29,10 +29,15 @@ stdenv.mkDerivation {
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       darwin.libobjc
-      darwin.apple_sdk.frameworks.IOKit
-      darwin.apple_sdk.frameworks.Security
+      darwin.apple_sdk
     ];
 
+  env = {
+    NIX_CFLAGS_COMPILE = toString [
+      "-Wno-error=implicit-function-declaration"
+    ];
+  };
+
   meta = {
     description = "Libfreefare project aims to provide a convenient API for MIFARE card manipulations";
     license = lib.licenses.lgpl3;
