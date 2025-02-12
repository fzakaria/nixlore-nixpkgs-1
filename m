From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.compiler: drop unnecessary Sphinx patch for GHC >= 9.8
Date: Wed, 12 Feb 2025 15:08:46 +0000
Message-ID: <381479.patch.31d4079f11d3@nixpkgs.nixlore.dev>
In-Reply-To: <381479@nixpkgs.nixlore.dev>
References: <381479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381479/commits/31d4079f11d3ebf4d1cfb9df74b3414f2eee4a97
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The line the patch touches is actually inside conditional code and isn't
executed with Sphinx 7, so we don't need to touch it.
---
 pkgs/development/compilers/ghc/common-hadrian.nix        | 9 ++++-----
 pkgs/development/compilers/ghc/docs-sphinx-7-ghc98.patch | 8 --------
 2 files changed, 4 insertions(+), 13 deletions(-)
 delete mode 100644 pkgs/development/compilers/ghc/docs-sphinx-7-ghc98.patch

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 7974cba0824c..d9e10c96234a 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -171,11 +171,10 @@
             # 9.8 and 9.10 don't run into this problem for some reason
             || (lib.versionAtLeast version "9.8" && lib.versionOlder version "9.11");
         in
-        [
-          # Fix docs build with Sphinx >= 7 https://gitlab.haskell.org/ghc/ghc/-/issues/24129
-          (if lib.versionAtLeast version "9.8"
-           then ./docs-sphinx-7-ghc98.patch
-           else ./docs-sphinx-7.patch )
+
+        # Fix docs build with Sphinx >= 7 https://gitlab.haskell.org/ghc/ghc/-/issues/24129
+        lib.optionals (lib.versionOlder version "9.8") [
+           ./docs-sphinx-7.patch
         ]
         ++ lib.optionals (lib.versionAtLeast version "9.6" && lib.versionOlder version "9.6.6") [
           (fetchpatch {
diff --git a/pkgs/development/compilers/ghc/docs-sphinx-7-ghc98.patch b/pkgs/development/compilers/ghc/docs-sphinx-7-ghc98.patch
deleted file mode 100644
index 3fc1a0f21561..000000000000
--- a/pkgs/development/compilers/ghc/docs-sphinx-7-ghc98.patch
+++ /dev/null
@@ -1,8 +0,0 @@
-Fix build of docs after sphinx update.
-https://github.com/sphinx-doc/sphinx/pull/11381
-https://gitlab.haskell.org/ghc/ghc/-/issues/24129
---- a/docs/users_guide/rtd-theme/layout.html
-+++ b/docs/users_guide/rtd-theme/layout.html
-@@ -28 +28 @@
--    <link rel="stylesheet" href="{{ pathto('_static/' + style, 1) }}" type="text/css" />
-+    <link rel="stylesheet" href="{{ pathto('_static/' + styles[-1], 1) }}" type="text/css" />
