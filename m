From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] saxon: use stdenvNoCC instead of stdenv
Date: Mon, 03 Mar 2025 23:00:36 +0000
Message-ID: <386860.patch.723f9b5d881f@nixpkgs.nixlore.dev>
In-Reply-To: <386860@nixpkgs.nixlore.dev>
References: <386860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386860/commits/723f9b5d881f0f4bbc0da909718f4abafd1e7b2c
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/java/saxon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/java/saxon/default.nix b/pkgs/development/libraries/java/saxon/default.nix
index 15f6d104a220..f0e34478e01e 100644
--- a/pkgs/development/libraries/java/saxon/default.nix
+++ b/pkgs/development/libraries/java/saxon/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchurl,
   unzip,
   jre,
@@ -27,7 +27,7 @@ let
       license ? lib.licenses.mpl20,
       updateScript ? null,
     }:
-    stdenv.mkDerivation (
+    stdenvNoCC.mkDerivation (
       finalAttrs:
       let
         mainProgram = if prog == null then pname else prog;
