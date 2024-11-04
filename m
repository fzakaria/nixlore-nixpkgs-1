From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.swagger-spec-validator: switch to pypa builder
Date: Mon, 04 Nov 2024 13:59:07 +0000
Message-ID: <353648.patch.d7ad361df4e1@nixpkgs.nixlore.dev>
In-Reply-To: <353648@nixpkgs.nixlore.dev>
References: <353648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353648/commits/d7ad361df4e170a21b5a33310fd259b7517d8398
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../swagger-spec-validator/default.nix            | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/swagger-spec-validator/default.nix b/pkgs/development/python-modules/swagger-spec-validator/default.nix
index 106444ae1836..a715fd235d01 100644
--- a/pkgs/development/python-modules/swagger-spec-validator/default.nix
+++ b/pkgs/development/python-modules/swagger-spec-validator/default.nix
@@ -2,9 +2,11 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   pyyaml,
   jsonschema,
-  six,
+  importlib-resources,
+  typing-extensions,
   pytestCheckHook,
   mock,
 }:
@@ -12,7 +14,7 @@
 buildPythonPackage rec {
   pname = "swagger-spec-validator";
   version = "3.0.4";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Yelp";
@@ -21,10 +23,13 @@ buildPythonPackage rec {
     hash = "sha256-8T0973g8JZKLCTpYqyScr/JAiFdBexEReUJoMQh4vO4=";
   };
 
-  propagatedBuildInputs = [
-    pyyaml
+  build-system = [ setuptools ];
+
+  dependencies = [
+    importlib-resources
     jsonschema
-    six
+    pyyaml
+    typing-extensions
   ];
 
   nativeCheckInputs = [
