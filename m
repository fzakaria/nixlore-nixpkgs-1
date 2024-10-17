From: "Jeremy Kolb" <kjeremy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lcov-cobertura: fix missing distutils at runtime
Date: Thu, 17 Oct 2024 17:49:24 +0000
Message-ID: <349333.patch.e40493401b13@nixpkgs.nixlore.dev>
In-Reply-To: <349333@nixpkgs.nixlore.dev>
References: <349333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349333/commits/e40493401b135cc26ccb71b7c5fae231b307eb9e
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lcov-cobertura/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/lcov-cobertura/default.nix b/pkgs/development/python-modules/lcov-cobertura/default.nix
index 0f1697c7f62f..f17dfec5900a 100644
--- a/pkgs/development/python-modules/lcov-cobertura/default.nix
+++ b/pkgs/development/python-modules/lcov-cobertura/default.nix
@@ -3,12 +3,14 @@
   buildPythonPackage,
   fetchPypi,
   pythonOlder,
+  setuptools,
+  distutils,
 }:
 
 buildPythonPackage rec {
   pname = "lcov-cobertura";
   version = "2.0.2";
-  format = "setuptools";
+  pyproject = true;
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
@@ -17,6 +19,9 @@ buildPythonPackage rec {
     hash = "sha256-xs40e/PuZ/jV0CDNZiYmo1lM8r5yfMY0qg0R+j9/E3Q=";
   };
 
+  build-system = [ setuptools ];
+  dependencies = [ distutils ];
+
   doCheck = true;
   pythonImportsCheck = [ "lcov_cobertura" ];
 
