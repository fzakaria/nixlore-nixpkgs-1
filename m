From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kivy-garden-modernmenu: remove
Date: Sun, 25 May 2025 19:37:52 +0000
Message-ID: <410904.patch.d2ed42f2dc68@nixpkgs.nixlore.dev>
In-Reply-To: <410904@nixpkgs.nixlore.dev>
References: <410904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410904/commits/d2ed42f2dc684c3d2550b0157d4d2a42f732f486
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kivy-garden/garden.modernmenu archived 2019-12-10
---
 .../kivy-garden-modernmenu/default.nix        | 45 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 47 deletions(-)
 delete mode 100644 pkgs/development/python-modules/kivy-garden-modernmenu/default.nix

diff --git a/pkgs/development/python-modules/kivy-garden-modernmenu/default.nix b/pkgs/development/python-modules/kivy-garden-modernmenu/default.nix
deleted file mode 100644
index 7ebb517f7de6..000000000000
--- a/pkgs/development/python-modules/kivy-garden-modernmenu/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  kivy,
-}:
-
-buildPythonPackage {
-  pname = "kivy-garden-modernmenu";
-  version = "0-unstable-2019-12-10";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "kivy-garden";
-    repo = "modernmenu";
-    rev = "681c3bf68b9ce2ebe653c2e6a9fcd2407bfe3e00";
-    hash = "sha256-0d4UhmRtuYwnYoZajjExavlvqkhGamiEQ8GjHWYnO88=";
-  };
-
-  strictDeps = true;
-
-  build-system = [
-    setuptools
-  ];
-
-  checkInputs = [
-    kivy
-  ];
-
-  pythonImportsCheck = [
-    "kivy_garden.modernmenu"
-  ];
-
-  preInstallCheck = ''
-    export HOME=$PWD
-  '';
-
-  meta = {
-    description = "Stylized menu system for Kivy";
-    homepage = "https://github.com/kivy-garden/modernmenu";
-    license = lib.licenses.mit;
-    teams = [ lib.teams.ngi ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b94e26f4121e..3050fafc0420 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -367,6 +367,7 @@ mapAliases ({
   keras-applications = throw "keras-applications has been removed because it's abandoned since 2022"; # added 2025-01-12
   keras-preprocessing = throw "keras-preprocessing has been removed because it's abandoned since 2024"; # added 2025-01-12
   keyring_24 = throw "keyring_24 has been removed, use keyring instead"; # added 2025-01-01
+  kivy-garden-modernmenu = throw "kivy-garden-modernmenu has been removed as it's abandoned since 2019"; # added 2505-05-25
   ldap = python-ldap; # added 2022-09-16
   lammps-cython = throw "lammps-cython no longer builds and is unmaintained"; # added 2021-07-04
   langchain-standard-tests = langchain-tests; # added 2025-01-22
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7517bfd26122..c0a71f5df10c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7511,8 +7511,6 @@ self: super: with self; {
 
   kivy-garden = callPackage ../development/python-modules/kivy-garden { };
 
-  kivy-garden-modernmenu = callPackage ../development/python-modules/kivy-garden-modernmenu { };
-
   kiwiki-client = callPackage ../development/python-modules/kiwiki-client { };
 
   kiwisolver = callPackage ../development/python-modules/kiwisolver { };
