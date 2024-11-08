From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] python313Packages.falcon: 3.1.3 -> 4.0.2
Date: Fri, 08 Nov 2024 22:49:48 +0000
Message-ID: <354627.patch.7e6ea1b67f4f@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/7e6ea1b67f4f22a6c8a817a8659c179710e5604c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://falcon.readthedocs.io/en/stable/changes/4.0.0.html
https://falcon.readthedocs.io/en/stable/changes/4.0.1.html
https://falcon.readthedocs.io/en/stable/changes/4.0.2.html
---
 pkgs/development/python-modules/falcon/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/falcon/default.nix b/pkgs/development/python-modules/falcon/default.nix
index cb2ff6942eb2..27492073c580 100644
--- a/pkgs/development/python-modules/falcon/default.nix
+++ b/pkgs/development/python-modules/falcon/default.nix
@@ -30,18 +30,19 @@
 
 buildPythonPackage rec {
   pname = "falcon";
-  version = "3.1.3";
-  format = "pyproject";
+  version = "4.0.2";
+  pyproject = true;
+
   disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
     owner = "falconry";
-    repo = pname;
+    repo = "falcon";
     rev = "refs/tags/${version}";
-    hash = "sha256-7719gOM8WQVjODwOSo7HpH3HMFFeCGQQYBKktBAevig=";
+    hash = "sha256-umNuHyZrdDGyrhQEG9+f08D4Wwrz6bVJ6ysw8pfbHv4=";
   };
 
-  nativeBuildInputs = [ setuptools ] ++ lib.optionals (!isPyPy) [ cython ];
+  build-system = [ setuptools ] ++ lib.optionals (!isPyPy) [ cython ];
 
   __darwinAllowLocalNetworking = true;
 
@@ -90,7 +91,8 @@ buildPythonPackage rec {
     ];
 
   meta = with lib; {
-    description = "Unladen web framework for building APIs and app backends";
+    changelog = "https://falcon.readthedocs.io/en/stable/changes/${version}.html";
+    description = "Ultra-reliable, fast ASGI+WSGI framework for building data plane APIs at scale";
     homepage = "https://falconframework.org/";
     license = licenses.asl20;
     maintainers = with maintainers; [ desiderius ];
