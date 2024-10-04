From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/30] guile-config: refactor
Date: Fri, 04 Oct 2024 16:38:20 +0000
Message-ID: <346464.patch.c643c8f5e908@nixpkgs.nixlore.dev>
In-Reply-To: <346464@nixpkgs.nixlore.dev>
References: <346464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346464/commits/c643c8f5e908ac01b3b20516fb1ca4c4328e0597
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- finalAttrs
- hammer
- strictDeps
- guile team
---
 pkgs/by-name/gu/guile-config/package.nix | 35 +++++++++++++++++-------
 1 file changed, 25 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/gu/guile-config/package.nix b/pkgs/by-name/gu/guile-config/package.nix
index d0fe7be0c87e..3ba0c662c902 100644
--- a/pkgs/by-name/gu/guile-config/package.nix
+++ b/pkgs/by-name/gu/guile-config/package.nix
@@ -1,17 +1,30 @@
-{ lib, stdenv, fetchFromGitLab, autoreconfHook, pkg-config, texinfo, guile }:
+{
+  lib,
+  autoreconfHook,
+  fetchFromGitLab,
+  guile,
+  pkg-config,
+  stdenv,
+  texinfo,
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "guile-config";
   version = "0.5.1";
 
   src = fetchFromGitLab {
     owner = "a-sassmannshausen";
     repo = "guile-config";
-    rev = version;
+    rev = finalAttrs.version;
     hash = "sha256-n4ukGCyIx5G1ITfKSqS6FGJ6dnDBsyxXKSFNi81E4Gg=";
   };
 
-  nativeBuildInputs = [ autoreconfHook pkg-config texinfo ];
+  nativeBuildInputs = [
+    autoreconfHook
+    guile
+    pkg-config
+    texinfo
+  ];
 
   buildInputs = [ guile ];
 
@@ -19,11 +32,13 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  meta = with lib; {
-    description = "Configuration management library for GNU Guile";
+  strictDeps = true;
+
+  meta = {
     homepage = "https://gitlab.com/a-sassmannshausen/guile-config";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = guile.meta.platforms;
+    description = "Configuration management library for GNU Guile";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ sikmir ];
+    inherit (guile.meta) platforms;
   };
-}
+})
