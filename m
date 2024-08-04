From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] recipe-scrapers: add downstream NixOS tests
Date: Sun, 04 Aug 2024 10:30:48 +0000
Message-ID: <332206.patch.3aa03e3843fc@nixpkgs.nixlore.dev>
In-Reply-To: <332206@nixpkgs.nixlore.dev>
References: <332206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332206/commits/3aa03e3843fcc5f6617751f8ba996239d7c1c90b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/recipe-scrapers/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/recipe-scrapers/default.nix b/pkgs/development/python-modules/recipe-scrapers/default.nix
index d82175c155a7..f64e8e68c8e2 100644
--- a/pkgs/development/python-modules/recipe-scrapers/default.nix
+++ b/pkgs/development/python-modules/recipe-scrapers/default.nix
@@ -11,6 +11,7 @@
   responses,
   setuptools,
   pythonOlder,
+  nixosTests,
 }:
 
 buildPythonPackage rec {
@@ -49,6 +50,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "recipe_scrapers" ];
 
+  passthru = {
+    tests = {
+      inherit (nixosTests) mealie tandoor-recipes;
+    };
+  };
+
   meta = with lib; {
     description = "Python package for scraping recipes data";
     homepage = "https://github.com/hhursev/recipe-scrapers";
