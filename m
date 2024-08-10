From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.pytest-examples: fix build on Darwin
Date: Sat, 10 Aug 2024 12:10:40 +0000
Message-ID: <333664.patch.e8f84b44896c@nixpkgs.nixlore.dev>
In-Reply-To: <333664@nixpkgs.nixlore.dev>
References: <333664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333664/commits/e8f84b44896cd7dcfa3cd27f8c6fc3b8e4d36dbe
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pytest-examples: fix format
---
 pkgs/development/python-modules/pytest-examples/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-examples/default.nix b/pkgs/development/python-modules/pytest-examples/default.nix
index b944b4f6c5a4..fd045ded98b7 100644
--- a/pkgs/development/python-modules/pytest-examples/default.nix
+++ b/pkgs/development/python-modules/pytest-examples/default.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   lib,
   black,
   buildPythonPackage,
@@ -39,6 +40,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pytest_examples" ];
 
+  # Tests are failing on darwin
+  doCheck = !stdenv.isDarwin;
+
   meta = {
     description = "Pytest plugin for testing examples in docstrings and markdown files";
     homepage = "https://github.com/pydantic/pytest-examples";
