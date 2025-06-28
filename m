From: "Benedikt Hiemer" <ben.email@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-redoc-tag: 0.1.0 -> 0.2.0
Date: Sat, 28 Jun 2025 13:20:48 +0000
Message-ID: <420756.patch.fa9f79c992c8@nixpkgs.nixlore.dev>
In-Reply-To: <420756@nixpkgs.nixlore.dev>
References: <420756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420756/commits/fa9f79c992c88e95c17707fe1eb2da6bc34f6a85
X-GitHub-Login: benhiemer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    Changelog: https://github.com/blueswen/mkdocs-redoc-tag/blob/v0.2.0/CHANGELOG
    Comparing changes: https://github.com/blueswen/mkdocs-redoc-tag/compare/v0.1.0...v0.2.0
---
 .../python-modules/mkdocs-redoc-tag/default.nix      | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-redoc-tag/default.nix b/pkgs/development/python-modules/mkdocs-redoc-tag/default.nix
index e3a6eac418f0..1b121ff00c78 100644
--- a/pkgs/development/python-modules/mkdocs-redoc-tag/default.nix
+++ b/pkgs/development/python-modules/mkdocs-redoc-tag/default.nix
@@ -3,34 +3,34 @@
   beautifulsoup4,
   buildPythonPackage,
   fetchFromGitHub,
+  hatchling,
   mkdocs,
   mkdocs-material,
   pytestCheckHook,
   pythonOlder,
-  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "mkdocs-redoc-tag";
-  version = "0.1.0";
+  version = "0.2.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "Blueswen";
     repo = "mkdocs-redoc-tag";
     tag = "v${version}";
-    hash = "sha256-TOGFch+Uto3qeVMaHqK8SEy0v0cKtHofoGE8T1mnBOk=";
+    hash = "sha256-pgJMcK8LZOj0niyRcbHi8Szsro2iNTj6hz6r24jrtVw=";
   };
 
+  build-system = [ hatchling ];
+
   propagatedBuildInputs = [
     mkdocs
     beautifulsoup4
   ];
 
-  nativeBuildInputs = [ setuptools ];
-
   nativeCheckInputs = [
     mkdocs-material
     pytestCheckHook
