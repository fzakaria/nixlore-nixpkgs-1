From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] clickable: Switch to buildPythonApplication
Date: Sat, 29 Jun 2024 12:57:38 +0000
Message-ID: <323368.patch.93ff8f23fc96@nixpkgs.nixlore.dev>
In-Reply-To: <323368@nixpkgs.nixlore.dev>
References: <323368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323368/commits/93ff8f23fc96805330196f50bd8d89d734ec2185
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/clickable/default.nix | 15 ++++-----------
 pkgs/top-level/all-packages.nix              |  2 +-
 2 files changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/clickable/default.nix b/pkgs/development/tools/clickable/default.nix
index 5400e4189379..dc03acd70b36 100644
--- a/pkgs/development/tools/clickable/default.nix
+++ b/pkgs/development/tools/clickable/default.nix
@@ -1,17 +1,10 @@
 { lib
 , fetchFromGitLab
-, buildPythonPackage
-, cookiecutter
-, requests
-, pyyaml
-, jsonschema
-, argcomplete
-, pytestCheckHook
-, watchdog
+, python3Packages
 , stdenv
 }:
 
-buildPythonPackage rec {
+python3Packages.buildPythonApplication rec {
   pname = "clickable";
   version = "7.11.0";
 
@@ -22,7 +15,7 @@ buildPythonPackage rec {
     sha256 = "sha256-OVS+FK2ABoKbBFLDc3drcjeaa3yO9/8Ah8FzlN2fd8g=";
   };
 
-  propagatedBuildInputs = [
+  propagatedBuildInputs = with python3Packages; [
     cookiecutter
     requests
     pyyaml
@@ -31,7 +24,7 @@ buildPythonPackage rec {
     watchdog
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
 
   disabledTests = [
     # Tests require docker
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 28f987a534bc..8fa707e4a6cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15171,7 +15171,7 @@ with pkgs;
 
   clean = callPackage ../development/compilers/clean { };
 
-  clickable = python3Packages.callPackage ../development/tools/clickable { };
+  clickable = callPackage ../development/tools/clickable { };
 
   closurecompiler = callPackage ../development/compilers/closure { };
 
