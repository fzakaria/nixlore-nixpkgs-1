From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.ghapi: refactor
Date: Sun, 01 Sep 2024 02:15:49 +0000
Message-ID: <338718.patch.5866807db706@nixpkgs.nixlore.dev>
In-Reply-To: <338718@nixpkgs.nixlore.dev>
References: <338718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338718/commits/5866807db706240e800e2325a56a4453ba6b3045
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ghapi/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ghapi/default.nix b/pkgs/development/python-modules/ghapi/default.nix
index 9e88007a08c4..feb509d4d87e 100644
--- a/pkgs/development/python-modules/ghapi/default.nix
+++ b/pkgs/development/python-modules/ghapi/default.nix
@@ -5,12 +5,13 @@
   fastcore,
   packaging,
   pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "ghapi";
   version = "1.0.6";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -21,7 +22,9 @@ buildPythonPackage rec {
     hash = "sha256-ii19wuFAxMiGce37TNXRNSdvMcGWQjCfPukeqxySYnc=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     fastcore
     packaging
   ];
@@ -34,6 +37,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python interface to GitHub's API";
     homepage = "https://github.com/fastai/ghapi";
+    changelog = "https://github.com/fastai/ghapi/releases/tag/${version}";
     license = with licenses; [ asl20 ];
     maintainers = with maintainers; [ fab ];
   };
