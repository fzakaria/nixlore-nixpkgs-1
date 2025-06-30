From: "Benedikt Hiemer" <ben.email@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-redoc-tag: 0.1.0 -> 0.2.0
Date: Mon, 30 Jun 2025 20:18:00 +0000
Message-ID: <421337.patch.4d695e3392a8@nixpkgs.nixlore.dev>
In-Reply-To: <421337@nixpkgs.nixlore.dev>
References: <421337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421337/commits/4d695e3392a8cbd5d8351a5f1e7fd5be596f947b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    Changelog: https://github.com/blueswen/mkdocs-redoc-tag/blob/v0.2.0/CHANGELOG
    Comparing changes: https://github.com/blueswen/mkdocs-redoc-tag/compare/v0.1.0...v0.2.0

(cherry picked from commit fa9f79c992c88e95c17707fe1eb2da6bc34f6a85)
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
