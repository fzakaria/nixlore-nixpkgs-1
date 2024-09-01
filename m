From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/49] zigpy-cli: 1.0.4 -> 1.0.5
Date: Sun, 01 Sep 2024 02:37:07 +0000
Message-ID: <338722.patch.b26957ee2016@nixpkgs.nixlore.dev>
In-Reply-To: <338722@nixpkgs.nixlore.dev>
References: <338722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338722/commits/b26957ee20160234ed5f519b626c91a004d1f0e7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zigpy/zigpy-cli/compare/refs/tags/v1.0.4...v1.0.5

Changelog: https://github.com/zigpy/zigpy-cli/releases/tag/v1.0.5
---
 pkgs/by-name/zi/zigpy-cli/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/zi/zigpy-cli/package.nix b/pkgs/by-name/zi/zigpy-cli/package.nix
index a1b86b3b8830..ce0007968b8a 100644
--- a/pkgs/by-name/zi/zigpy-cli/package.nix
+++ b/pkgs/by-name/zi/zigpy-cli/package.nix
@@ -5,14 +5,14 @@
 
 python3.pkgs.buildPythonPackage rec {
   pname = "zigpy-cli";
-  version = "1.0.4";
+  version = "1.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zigpy";
     repo = "zigpy-cli";
     rev = "refs/tags/v${version}";
-    hash = "sha256-OxVSEBo+wFEBZnWpmQ4aUZWppCh0oavxlQvwDXiWiG8=";
+    hash = "sha256-69E6PkrCE5S498pO33uEz7g2dV41H0vNfFinUHDATTQ=";
   };
 
   postPatch = ''
@@ -21,11 +21,11 @@ python3.pkgs.buildPythonPackage rec {
       --replace-fail 'dynamic = ["version"]' 'version = "${version}"'
   '';
 
-  nativeBuildInputs = with python3.pkgs; [
+  build-system = with python3.pkgs; [
     setuptools
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     bellows
     click
     coloredlogs
@@ -33,7 +33,7 @@ python3.pkgs.buildPythonPackage rec {
     zigpy
     zigpy-deconz
     zigpy-xbee
-    # zigpy-zboss # not packaged
+    zigpy-zboss
     zigpy-zigate
     zigpy-znp
   ];
@@ -53,7 +53,7 @@ python3.pkgs.buildPythonPackage rec {
     description = "Command line interface for zigpy";
     mainProgram = "zigpy";
     homepage = "https://github.com/zigpy/zigpy-cli";
-    changelog = "https://github.com/zigpy/zigpy/releases/tag/v${version}";
+    changelog = "https://github.com/zigpy/zigpy-cli/releases/tag/v${version}";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ SuperSandro2000 ];
     platforms = platforms.linux;
