From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vfblib: 0.8.2 -> 0.9.1
Date: Sun, 02 Feb 2025 17:53:47 +0000
Message-ID: <378889.patch.9bdd0cffcdff@nixpkgs.nixlore.dev>
In-Reply-To: <378889@nixpkgs.nixlore.dev>
References: <378889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378889/commits/9bdd0cffcdff05e6b802667344d5369dee5155dc
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vfblib/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/vfblib/default.nix b/pkgs/development/python-modules/vfblib/default.nix
index d6a386b0e00e..4bd46a3f8fba 100644
--- a/pkgs/development/python-modules/vfblib/default.nix
+++ b/pkgs/development/python-modules/vfblib/default.nix
@@ -5,7 +5,9 @@
   buildPythonPackage,
   pytestCheckHook,
   setuptools,
+  setuptools-scm,
   fonttools,
+  orjson,
   typing-extensions,
   ufonormalizer,
   ufolib2,
@@ -14,20 +16,24 @@
 
 buildPythonPackage rec {
   pname = "vfblib";
-  version = "0.8.2";
+  version = "0.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LucasFonts";
     repo = "vfbLib";
     rev = "v${version}";
-    hash = "sha256-padx8tq17IcO73mkSYzLCce1FCixnO0ljujKcjSDqKY=";
+    hash = "sha256-D37i4dJPWGruwhLVEEPY3mzu0ONM38JTbC3Pt+/35lQ=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   dependencies = [
     fonttools
+    orjson
     typing-extensions
     ufonormalizer
     ufolib2
