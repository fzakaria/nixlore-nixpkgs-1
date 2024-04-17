From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.broadlink: refactor
Date: Wed, 17 Apr 2024 16:39:46 +0000
Message-ID: <304835.patch.c7c5b87f9610@nixpkgs.nixlore.dev>
In-Reply-To: <304835@nixpkgs.nixlore.dev>
References: <304835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304835/commits/c7c5b87f9610924e3b9520c4c7348f58afc6df1b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/broadlink/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/broadlink/default.nix b/pkgs/development/python-modules/broadlink/default.nix
index 5e0600516386..bfcd6350d5f8 100644
--- a/pkgs/development/python-modules/broadlink/default.nix
+++ b/pkgs/development/python-modules/broadlink/default.nix
@@ -3,12 +3,13 @@
 , fetchPypi
 , cryptography
 , pythonOlder
+, setuptools
 }:
 
 buildPythonPackage rec {
   pname = "broadlink";
   version = "0.19.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -17,7 +18,11 @@ buildPythonPackage rec {
     hash = "sha256-ID5YpUjio68xChs6ZhTQBW995kqbmwsASRJKQ1a5M2U=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     cryptography
   ];
 
