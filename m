From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/30] guile-aspell: refactor
Date: Fri, 04 Oct 2024 16:38:15 +0000
Message-ID: <346464.patch.18c2365dca87@nixpkgs.nixlore.dev>
In-Reply-To: <346464@nixpkgs.nixlore.dev>
References: <346464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346464/commits/18c2365dca87c2235524bc9238cdaf602fee951b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- nixfmt-rfc-style
- outputs
- get rid of nested with
---
 pkgs/by-name/gu/guile-aspell/package.nix | 44 +++++++++++++-----------
 1 file changed, 23 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/gu/guile-aspell/package.nix b/pkgs/by-name/gu/guile-aspell/package.nix
index cf5e51e2540b..1b398e9cae1d 100644
--- a/pkgs/by-name/gu/guile-aspell/package.nix
+++ b/pkgs/by-name/gu/guile-aspell/package.nix
@@ -1,11 +1,12 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, guile
-, autoreconfHook
-, pkg-config
-, aspell
-, texinfo
+{
+  lib,
+  aspell,
+  autoreconfHook,
+  fetchFromGitHub,
+  guile,
+  pkg-config,
+  stdenv,
+  texinfo,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -19,28 +20,29 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-CvLECZLwf4MujAQCL3I81O5xFvq6ezVhV0BjbqI3mR0=";
   };
 
-  strictDeps = true;
+  outputs = [
+    "out"
+    "info"
+  ];
 
   nativeBuildInputs = [
-    guile
     autoreconfHook
+    guile
     pkg-config
     texinfo
   ];
 
-  buildInputs = [
-    guile
-  ];
+  buildInputs = [ guile ];
 
-  propagatedBuildInputs = [
-    aspell
-  ];
+  propagatedBuildInputs = [ aspell ];
 
-  meta = with lib; {
-    description = "Guile bindings for the aspell library";
+  strictDeps = true;
+
+  meta = {
     homepage = "https://github.com/spk121/guile-aspell";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ snowflake ];
-    platforms = guile.meta.platforms;
+    description = "Guile bindings for the aspell library";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ snowflake ];
+    inherit (guile.meta) platforms;
   };
 })
