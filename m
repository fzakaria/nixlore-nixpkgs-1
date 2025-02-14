From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ale-py: 0.10.1 -> 0.10.2
Date: Fri, 14 Feb 2025 14:34:35 +0000
Message-ID: <382070.patch.c7032bb4d402@nixpkgs.nixlore.dev>
In-Reply-To: <382070@nixpkgs.nixlore.dev>
References: <382070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382070/commits/c7032bb4d4028c63115c3a2d6c4f49a032a7d900
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Farama-Foundation/Arcade-Learning-Environment/compare/refs/tags/v0.10.1...v0.10.2

Changelog: https://github.com/Farama-Foundation/Arcade-Learning-Environment/releases/tag/v0.10.2
---
 .../python-modules/ale-py/default.nix         | 29 ++++++++++---------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/ale-py/default.nix b/pkgs/development/python-modules/ale-py/default.nix
index 8eebc721928e..73798537809a 100644
--- a/pkgs/development/python-modules/ale-py/default.nix
+++ b/pkgs/development/python-modules/ale-py/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
 
   # build-system
@@ -19,25 +19,22 @@
   importlib-resources,
   numpy,
   typing-extensions,
-  importlib-metadata,
 
-  # checks
+  # tests
   gymnasium,
   pytestCheckHook,
-
-  stdenv,
 }:
 
 buildPythonPackage rec {
   pname = "ale-py";
-  version = "0.10.1";
+  version = "0.10.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Farama-Foundation";
     repo = "Arcade-Learning-Environment";
     tag = "v${version}";
-    hash = "sha256-MDMCYnyLZYbQXwyr5VuPeVEop825nD++yQ7hhsW4BX8=";
+    hash = "sha256-CGUlQFQoQZqs+Jd3IU/o50VwX+tEHrs3KHrcVWahEpo=";
   };
 
   build-system = [
@@ -57,7 +54,7 @@ buildPythonPackage rec {
     importlib-resources
     numpy
     typing-extensions
-  ] ++ lib.optionals (pythonOlder "3.10") [ importlib-metadata ];
+  ];
 
   postPatch =
     # Relax the pybind11 version
@@ -75,10 +72,13 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  # test_atari_env.py::test_check_env fails on the majority of the environments because the ROM are missing.
-  # The user is expected to manually download the roms:
-  # https://github.com/Farama-Foundation/Arcade-Learning-Environment/blob/v0.9.0/docs/faq.md#i-downloaded-ale-and-i-installed-it-successfully-but-i-cannot-find-any-rom-file-at-roms-do-i-have-to-get-them-somewhere-else
-  disabledTests = [ "test_check_env" ];
+  disabledTests = [
+    # test_atari_env.py tests fail on the majority of the environments because the ROM are missing.
+    # The user is expected to manually download the roms:
+    # https://github.com/Farama-Foundation/Arcade-Learning-Environment/blob/v0.9.0/docs/faq.md#i-downloaded-ale-and-i-installed-it-successfully-but-i-cannot-find-any-rom-file-at-roms-do-i-have-to-get-them-somewhere-else
+    "test_check_env"
+    "test_sound_obs"
+  ];
 
   meta = {
     description = "Simple framework that allows researchers and hobbyists to develop AI agents for Atari 2600 games";
@@ -87,6 +87,9 @@ buildPythonPackage rec {
     changelog = "https://github.com/Farama-Foundation/Arcade-Learning-Environment/releases/tag/v${version}";
     license = lib.licenses.gpl2;
     maintainers = with lib.maintainers; [ billhuang ];
-    broken = stdenv.hostPlatform.isDarwin; # fails to link with missing library
+    badPlatforms = [
+      # fails to link with missing library
+      lib.systems.inspect.patterns.isDarwin
+    ];
   };
 }
