From: "Samuel Hierholzer (Adfinis AG)" <samuel.hierholzer@adfinis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible-builder: Add missing dependency packaging
Date: Mon, 07 Apr 2025 06:50:16 +0000
Message-ID: <396745.patch.c7bba63404ba@nixpkgs.nixlore.dev>
In-Reply-To: <396745@nixpkgs.nixlore.dev>
References: <396745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396745/commits/c7bba63404baaba40c3ec7c33696447a4d8b8f32
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/ansible-builder/default.nix | 7 +++----
 pkgs/top-level/python-packages.nix                         | 4 +++-
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/ansible-builder/default.nix b/pkgs/development/python-modules/ansible-builder/default.nix
index 84d32152864b..ff20c5aef2c7 100644
--- a/pkgs/development/python-modules/ansible-builder/default.nix
+++ b/pkgs/development/python-modules/ansible-builder/default.nix
@@ -3,12 +3,12 @@
   setuptools,
   setuptools-scm,
   jsonschema,
-  requirements-parser,
   pyyaml,
   podman,
   fetchPypi,
   bindep,
   buildPythonPackage,
+  packaging,
 }:
 
 buildPythonPackage rec {
@@ -33,13 +33,12 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
-  buildInputs = [ bindep ];
-
   dependencies = [
     podman
+    bindep
     jsonschema
-    requirements-parser
     pyyaml
+    packaging
   ];
 
   meta = with lib; {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 99c83287646f..5b333b5a5dd7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -682,7 +682,9 @@ self: super: with self; {
 
   ansible = callPackage ../development/python-modules/ansible { };
 
-  ansible-builder = callPackage ../development/python-modules/ansible-builder { };
+  ansible-builder = callPackage ../development/python-modules/ansible-builder {
+    inherit (pkgs) podman;
+  };
 
   ansible-compat = callPackage ../development/python-modules/ansible-compat { };
 
