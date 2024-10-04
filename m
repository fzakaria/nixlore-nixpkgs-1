From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/30] guile-gcrypt: refactor
Date: Fri, 04 Oct 2024 16:38:22 +0000
Message-ID: <346464.patch.ede40f29234a@nixpkgs.nixlore.dev>
In-Reply-To: <346464@nixpkgs.nixlore.dev>
References: <346464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346464/commits/ede40f29234ab36dad64ede23c02a2caa614e9e0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- finalAttrs
- hammer
- strictDeps
- guile team
---
 pkgs/by-name/gu/guile-gcrypt/package.nix | 44 ++++++++++++++----------
 1 file changed, 25 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/gu/guile-gcrypt/package.nix b/pkgs/by-name/gu/guile-gcrypt/package.nix
index 3b6aa220ae92..5ecc381d7795 100644
--- a/pkgs/by-name/gu/guile-gcrypt/package.nix
+++ b/pkgs/by-name/gu/guile-gcrypt/package.nix
@@ -1,11 +1,12 @@
-{ lib
-, stdenv
-, fetchFromGitea
-, guile
-, libgcrypt
-, autoreconfHook
-, pkg-config
-, texinfo
+{
+  lib,
+  autoreconfHook,
+  fetchFromGitea,
+  guile,
+  libgcrypt,
+  pkg-config,
+  stdenv,
+  texinfo,
 }:
 
 stdenv.mkDerivation rec {
@@ -20,27 +21,32 @@ stdenv.mkDerivation rec {
     hash = "sha256-vbm31EsOJiMeTs2tu5KPXckxPcAQbi3/PGJ5EHCC5VQ=";
   };
 
-  strictDeps = true;
   nativeBuildInputs = [
-    autoreconfHook guile libgcrypt pkg-config texinfo
-  ];
-  buildInputs = [
+    autoreconfHook
     guile
-  ];
-  propagatedBuildInputs = [
     libgcrypt
+    pkg-config
+    texinfo
   ];
+
+  buildInputs = [ guile ];
+
+  propagatedBuildInputs = [ libgcrypt ];
+
   makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
+
   doCheck = true;
 
+  strictDeps = true;
+
   # In procedure bytevector-u8-ref: Argument 2 out of range
   dontStrip = stdenv.hostPlatform.isDarwin;
 
-  meta = with lib; {
-    description = "Bindings to Libgcrypt for GNU Guile";
+  meta = {
     homepage = "https://notabug.org/cwebber/guile-gcrypt";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ethancedwards8 ];
-    platforms = guile.meta.platforms;
+    description = "Bindings to Libgcrypt for GNU Guile";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    inherit (guile.meta) platforms;
   };
 }
