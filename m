From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python3Packages.aiotractive: 0.7.0 -> 1.0.0
Date: Fri, 08 Nov 2024 22:40:56 +0000
Message-ID: <354622.patch.671e90320441@nixpkgs.nixlore.dev>
In-Reply-To: <354622@nixpkgs.nixlore.dev>
References: <354622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354622/commits/671e9032044120dce9444748fb46849e00784891
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zhulik/aiotractive/compare/v0.7.0...v1.0.0

Changelog: https://github.com/zhulik/aiotractive/releases/tag/v1.0.0
---
 pkgs/development/python-modules/aiotractive/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiotractive/default.nix b/pkgs/development/python-modules/aiotractive/default.nix
index 6dc3739c4e0a..a61b92a87d14 100644
--- a/pkgs/development/python-modules/aiotractive/default.nix
+++ b/pkgs/development/python-modules/aiotractive/default.nix
@@ -3,26 +3,28 @@
   aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
+  orjson,
   setuptools,
   yarl,
 }:
 
 buildPythonPackage rec {
   pname = "aiotractive";
-  version = "0.7.0";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zhulik";
     repo = "aiotractive";
     tag = "v${version}";
-    hash = "sha256-tdeRl3fY+OPlLnh/KixdKSy6WLIH/qQR3icoUkKGeGo=";
+    hash = "sha256-pU6Ugd4l9+oUWJAd1hT3oBPfXK5NEjOg+k3YN52C3B8=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     aiohttp
+    orjson
     yarl
   ];
 
