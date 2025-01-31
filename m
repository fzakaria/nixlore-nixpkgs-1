From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.twill: 3.2.5 -> 3.3
Date: Fri, 31 Jan 2025 19:35:51 +0000
Message-ID: <378345.patch.92d72c3944df@nixpkgs.nixlore.dev>
In-Reply-To: <378345@nixpkgs.nixlore.dev>
References: <378345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378345/commits/92d72c3944dfd96d977907fe6c26e76f227babac
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/twill-tools/twill/releases/tag/v3.3
---
 pkgs/development/python-modules/twill/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/twill/default.nix b/pkgs/development/python-modules/twill/default.nix
index f9013e4d8a1d..fd3f3f4144a7 100644
--- a/pkgs/development/python-modules/twill/default.nix
+++ b/pkgs/development/python-modules/twill/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  flask,
   httpx,
   lxml,
   pyparsing,
@@ -13,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "twill";
-  version = "3.2.5";
+  version = "3.3";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-/WIcM/zQ2UjGlGiJRYg9iTCQayzisxGBa5P0/2FDK2Q=";
+    hash = "sha256-IprmAuqwzMwB6ryw0GsdRfeFK6ABP4nBM6VdlfgGNoQ=";
   };
 
   pythonRelaxDeps = [ "lxml" ];
@@ -34,6 +35,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    flask
     pytestCheckHook
     quixote
   ];
