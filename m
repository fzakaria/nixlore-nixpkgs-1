From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sosreport: use callPackage
Date: Sun, 11 May 2025 04:10:06 +0000
Message-ID: <406056.patch.a83d7d1bd803@nixpkgs.nixlore.dev>
In-Reply-To: <406056@nixpkgs.nixlore.dev>
References: <406056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406056/commits/a83d7d1bd803adc1f743ce088f97c0791dbe9001
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/logging/sosreport/default.nix | 12 ++++--------
 pkgs/top-level/all-packages.nix                 |  2 +-
 2 files changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/logging/sosreport/default.nix b/pkgs/applications/logging/sosreport/default.nix
index ccd49916804d..af8f7c768f2d 100644
--- a/pkgs/applications/logging/sosreport/default.nix
+++ b/pkgs/applications/logging/sosreport/default.nix
@@ -1,15 +1,11 @@
 {
   lib,
-  buildPythonPackage,
+  python3Packages,
   fetchFromGitHub,
   gettext,
-  packaging,
-  pexpect,
-  pyyaml,
-  setuptools,
 }:
 
-buildPythonPackage rec {
+python3Packages.buildPythonPackage rec {
   pname = "sosreport";
   version = "4.9.1";
   pyproject = true;
@@ -21,13 +17,13 @@ buildPythonPackage rec {
     hash = "sha256-97S8b4PfjUN8uzvp01PGCLs4J3CbwpJsgBKtY8kI0HE=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ python3Packages.setuptools ];
 
   nativeBuildInputs = [
     gettext
   ];
 
-  dependencies = [
+  dependencies = with python3Packages; [
     packaging
     pexpect
     pyyaml
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ad1bacc7f5e4..41cafc4ae8cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12783,7 +12783,7 @@ with pkgs;
     singularity-overriden-nixos
     ;
 
-  sosreport = python3Packages.callPackage ../applications/logging/sosreport { };
+  sosreport = callPackage ../applications/logging/sosreport { };
 
   inherit (callPackages ../development/libraries/wlroots { })
     wlroots_0_17
