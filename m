From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] python312Packages.ircstates: 0.12.1 -> 0.13.0
Date: Wed, 02 Oct 2024 14:49:02 +0000
Message-ID: <345945.patch.e69ddddccabb@nixpkgs.nixlore.dev>
In-Reply-To: <345945@nixpkgs.nixlore.dev>
References: <345945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345945/commits/e69ddddccabb47298ab9845272044e7b8a243594
X-GitHub-Login: jmatsushita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jesopo/ircstates/compare/v0.12.1...v0.13.0
---
 .../python-modules/ircstates/default.nix      | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/ircstates/default.nix b/pkgs/development/python-modules/ircstates/default.nix
index ab28fb911aa3..3efe469fe093 100644
--- a/pkgs/development/python-modules/ircstates/default.nix
+++ b/pkgs/development/python-modules/ircstates/default.nix
@@ -2,36 +2,36 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
+  setuptools,
   irctokens,
   pendulum,
   freezegun,
-  python,
+  unittestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "ircstates";
-  version = "0.12.1";
-  format = "setuptools";
-  disabled = pythonOlder "3.6"; # f-strings
+  version = "0.13.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jesopo";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-F9yOY3YBacyoUzNTvPs7pxp6yNx08tiq1jWQKhGiagc=";
+    hash = "sha256-Mq9aOj6PXzPjaz3ofoPcAbur59oUWffmEg8aHt0v+0Q=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     irctokens
     pendulum
   ];
 
-  nativeCheckInputs = [ freezegun ];
-
-  checkPhase = ''
-    ${python.interpreter} -m unittest test
-  '';
+  nativeCheckInputs = [
+    freezegun
+    unittestCheckHook
+  ];
 
   pythonImportsCheck = [ "ircstates" ];
 
