From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pychess: use writableTmpDirAsHomeHook
Date: Thu, 17 Apr 2025 19:47:46 +0000
Message-ID: <399555.patch.1d2342f46307@nixpkgs.nixlore.dev>
In-Reply-To: <399555@nixpkgs.nixlore.dev>
References: <399555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399555/commits/1d2342f46307eb1da5f9a855f4de943f7232be2c
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pychess/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/py/pychess/package.nix b/pkgs/by-name/py/pychess/package.nix
index fdf109bb150a..c1e86e79b441 100644
--- a/pkgs/by-name/py/pychess/package.nix
+++ b/pkgs/by-name/py/pychess/package.nix
@@ -8,6 +8,7 @@
   gtk3,
   gst_all_1,
   gtksourceview,
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -25,6 +26,7 @@ python3Packages.buildPythonApplication rec {
     pkg-config
     gobject-introspection
     wrapGAppsHook3
+    writableTmpDirAsHomeHook
   ];
 
   buildInputs = [
@@ -50,7 +52,6 @@ python3Packages.buildPythonApplication rec {
   '';
 
   preBuild = ''
-    export HOME=$(mktemp -d)
     export PYTHONPATH=./lib:$PYTHONPATH
     python pgn2ecodb.py
     python create_theme_preview.py
