From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.denonavr: 1.0.0 -> 1.0.1
Date: Sat, 30 Nov 2024 14:44:52 +0000
Message-ID: <360447.patch.c163ffa40390@nixpkgs.nixlore.dev>
In-Reply-To: <360447@nixpkgs.nixlore.dev>
References: <360447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360447/commits/c163ffa40390782f7f7312b667e46441f8f3d9c7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ol-iver/denonavr/releases/tag/1.0.1
---
 .../development/python-modules/denonavr/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/denonavr/default.nix b/pkgs/development/python-modules/denonavr/default.nix
index 4c668367fb00..d02025c0107d 100644
--- a/pkgs/development/python-modules/denonavr/default.nix
+++ b/pkgs/development/python-modules/denonavr/default.nix
@@ -6,7 +6,6 @@
   buildPythonPackage,
   defusedxml,
   fetchFromGitHub,
-  fetchpatch2,
   ftfy,
   httpx,
   netifaces,
@@ -20,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "denonavr";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -29,17 +28,9 @@ buildPythonPackage rec {
     owner = "ol-iver";
     repo = "denonavr";
     rev = "refs/tags/${version}";
-    hash = "sha256-/K2pz3B4H205grDeuMWZmEeA4wJqKhP0XdpmbqFguTM=";
+    hash = "sha256-9nY1z6CX8uha/m3OOUyadrKmpbUsgL16CB2ySElOTck=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      name = "pytest-httpx-compat.patch";
-      url = "https://github.com/ol-iver/denonavr/commit/5320aadae91135a8c208c83d82688ddf26eb6498.patch";
-      hash = "sha256-F9R5GJ1XK3lHWLY+OgzKu3+xCosK3nX4EII9J1jhlys=";
-    })
-  ];
-
   pythonRelaxDeps = [ "defusedxml" ];
 
   build-system = [ setuptools ];
