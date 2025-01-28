From: "Kat Inskip" <kat@inskip.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] python3Packages.cpycppyy: use python instead of python3 for py313
Date: Tue, 28 Jan 2025 10:32:46 +0000
Message-ID: <377524.patch.a2b1a0c8fcbd@nixpkgs.nixlore.dev>
In-Reply-To: <377524@nixpkgs.nixlore.dev>
References: <377524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377524/commits/a2b1a0c8fcbd6c16c38d8d7ee6a4f778f16fdbe6
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cpycppyy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cpycppyy/default.nix b/pkgs/development/python-modules/cpycppyy/default.nix
index bd0bc86e1bf4..f616a44cf16b 100644
--- a/pkgs/development/python-modules/cpycppyy/default.nix
+++ b/pkgs/development/python-modules/cpycppyy/default.nix
@@ -6,9 +6,9 @@
   cmake,
   buildPythonPackage,
   setuptools,
-  python3,
   wheel,
   pip,
+  python,
   stdenv,
 }:
 
@@ -61,7 +61,7 @@ buildPythonPackage rec {
   '';
 
   postInstall = ''
-    cp libcppyy.so $out/${python3.sitePackages}/
+    cp libcppyy.so $out/${python.sitePackages}/
   '';
 
   meta = {
