From: "Ivy Fan-Chiang" <dev@ivyfanchiang.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yara-x: 1.3.0 -> 1.4.0, python313Packages.yara-x: 1.3.0 -> 1.4.0
Date: Wed, 02 Jul 2025 15:49:16 +0000
Message-ID: <421827.patch.e6ca44acad96@nixpkgs.nixlore.dev>
In-Reply-To: <421827@nixpkgs.nixlore.dev>
References: <421827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421827/commits/e6ca44acad968c5144e1107f6305f6f920082a49
X-GitHub-Login: hexadecimalDinosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yara-x/package.nix                 | 6 +++---
 pkgs/development/python-modules/yara-x/default.nix | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ya/yara-x/package.nix b/pkgs/by-name/ya/yara-x/package.nix
index 9f8d504bb92c..8bbea30c4271 100644
--- a/pkgs/by-name/ya/yara-x/package.nix
+++ b/pkgs/by-name/ya/yara-x/package.nix
@@ -12,17 +12,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "yara-x";
-  version = "1.3.0";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "VirusTotal";
     repo = "yara-x";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4SWvLMDnD1VPH5iOZ3zKHd2T7IMTwpQ+vR4l/2xken0=";
+    hash = "sha256-MW/3czdHOpw5tycuITIcCTzms4VpNHn/IVIlEySc2C8=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-FombvZwsngV/WeBO/oc2k21KElSGGlguw6mItiSxsH0=";
+  cargoHash = "sha256-MbNz2O6ah95XnTd7I46MnXrc9pWDl/Y1sjIklU44NaE=";
 
   nativeBuildInputs = [
     installShellFiles
diff --git a/pkgs/development/python-modules/yara-x/default.nix b/pkgs/development/python-modules/yara-x/default.nix
index cdfbcad03f9a..445ffbd15e15 100644
--- a/pkgs/development/python-modules/yara-x/default.nix
+++ b/pkgs/development/python-modules/yara-x/default.nix
@@ -9,7 +9,7 @@
 }:
 buildPythonPackage rec {
   pname = "yara-x";
-  version = "1.3.0";
+  version = "1.4.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -18,14 +18,14 @@ buildPythonPackage rec {
     owner = "VirusTotal";
     repo = "yara-x";
     tag = "v${version}";
-    hash = "sha256-4SWvLMDnD1VPH5iOZ3zKHd2T7IMTwpQ+vR4l/2xken0=";
+    hash = "sha256-MW/3czdHOpw5tycuITIcCTzms4VpNHn/IVIlEySc2C8=";
   };
 
   buildAndTestSubdir = "py";
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname src version;
-    hash = "sha256-FombvZwsngV/WeBO/oc2k21KElSGGlguw6mItiSxsH0=";
+    hash = "sha256-MbNz2O6ah95XnTd7I46MnXrc9pWDl/Y1sjIklU44NaE=";
   };
 
   nativeBuildInputs = [
