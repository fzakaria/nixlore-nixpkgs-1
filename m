From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] itstool: use spliced python3Packages instead of python3.pkgs
Date: Fri, 13 Sep 2024 10:37:21 +0000
Message-ID: <341556.patch.6ac6165f2775@nixpkgs.nixlore.dev>
In-Reply-To: <341556@nixpkgs.nixlore.dev>
References: <341556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341556/commits/6ac6165f2775a10c721fff1bf3f775f6dd4aa0ad
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itstool/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/it/itstool/package.nix b/pkgs/by-name/it/itstool/package.nix
index 56dd16ca9816..ba44b41da048 100644
--- a/pkgs/by-name/it/itstool/package.nix
+++ b/pkgs/by-name/it/itstool/package.nix
@@ -2,8 +2,7 @@
   stdenv,
   lib,
   fetchurl,
-  buildPackages,
-  python3,
+  python3Packages,
   versionCheckHook,
 }:
 
@@ -19,13 +18,13 @@ stdenv.mkDerivation rec {
   strictDeps = true;
 
   nativeBuildInputs = [
-    buildPackages.python3
-    buildPackages.python3.pkgs.libxml2
-    python3.pkgs.wrapPython
+    python3Packages.python
+    python3Packages.libxml2
+    python3Packages.wrapPython
   ];
 
   pythonPath = [
-    python3.pkgs.libxml2
+    python3Packages.libxml2
   ];
 
   postFixup = ''
