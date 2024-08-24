From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python3.apt: init at 2.8.0"
Date: Sat, 24 Aug 2024 16:15:23 +0000
Message-ID: <337041.patch.7da5cac14d6e@nixpkgs.nixlore.dev>
In-Reply-To: <337041@nixpkgs.nixlore.dev>
References: <337041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337041/commits/7da5cac14d6e0117eec9d9bd073aee326e828259
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ec0b212f625d223acd4f4d8edba538bac5e8f8b8.

This is a duplicate of the existing python3Packages.python-apt, and
introducing it broke eval of that package (because now "apt" in the
Python package set doesn't refer to pkgs.apt, as that package
expects).
---
 .../python-modules/apt/default.nix            | 44 -------------------
 pkgs/top-level/python-packages.nix            |  4 --
 2 files changed, 48 deletions(-)
 delete mode 100644 pkgs/development/python-modules/apt/default.nix

diff --git a/pkgs/development/python-modules/apt/default.nix b/pkgs/development/python-modules/apt/default.nix
deleted file mode 100644
index d4d51af3d593..000000000000
--- a/pkgs/development/python-modules/apt/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  setuptools,
-  wheel,
-  fetchFromGitLab,
-  apt,
-  dpkg,
-}:
-
-buildPythonPackage rec {
-  pname = "apt";
-  version = "2.8.0";
-  pyproject = true;
-
-  src = fetchFromGitLab {
-    domain = "salsa.debian.org";
-    owner = "apt-team";
-    repo = "python-apt";
-    rev = version;
-    hash = "sha256-7l7rgyJ28iQuL6ShF/KYwL/kAXpLPTqnUIavVxNF+wU=";
-  };
-
-  build-system = [
-    setuptools
-    wheel
-  ];
-
-  buildInputs = [
-    apt
-  ];
-
-  nativeBuildInputs = [
-    # dpkg-parsechangelog for setup.py
-    dpkg
-  ];
-
-  meta = {
-    description = "apt module for python";
-    homepage = "https://salsa.debian.org/apt-team/python-apt.git";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ mkg20001 ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5cfbe4612672..a826cd6129c6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -719,10 +719,6 @@ self: super: with self; {
 
   apsw = callPackage ../development/python-modules/apsw { };
 
-  apt = callPackage ../development/python-modules/apt {
-     apt = super.pkgs.apt;
-  };
-
   apycula = callPackage ../development/python-modules/apycula { };
 
   aqipy-atmotech = callPackage ../development/python-modules/aqipy-atmotech { };
