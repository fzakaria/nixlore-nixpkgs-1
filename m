From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mutag: remove
Date: Sun, 25 May 2025 21:29:22 +0000
Message-ID: <410927.patch.884fc66c3839@nixpkgs.nixlore.dev>
In-Reply-To: <410927@nixpkgs.nixlore.dev>
References: <410927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410927/commits/884fc66c3839597badc64f3de6410cd3cb8d5a7f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not used by any other package, upstream unmaintained since 2018.
---
 .../python-modules/mutag/default.nix          | 40 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/development/python-modules/mutag/default.nix

diff --git a/pkgs/development/python-modules/mutag/default.nix b/pkgs/development/python-modules/mutag/default.nix
deleted file mode 100644
index 6f7bf72c4a6e..000000000000
--- a/pkgs/development/python-modules/mutag/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pyparsing,
-  pythonOlder,
-  setuptools,
-}:
-
-buildPythonPackage {
-  pname = "mutag";
-  version = "0.0.2-unstable-2018-08-20";
-  pyproject = true;
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchFromGitHub {
-    owner = "aroig";
-    repo = "mutag";
-    rev = "9425169eb5d4aa9eb09f2809a09b83855b3acbef";
-    hash = "sha256-fEMmFRoFyLkqusAuhdx3XEPaPsu1x86ACAz9Vkl9YfA=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ pyparsing ];
-
-  # Module has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "mutag" ];
-
-  meta = with lib; {
-    description = "Script to change email tags in a mu indexed maildir";
-    homepage = "https://github.com/aroig/mutag";
-    license = licenses.gpl3Plus;
-    maintainers = [ ];
-    mainProgram = "mutag";
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b94e26f4121e..a140b395b247 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -423,6 +423,7 @@ mapAliases ({
   mox3 = throw "mox3 was removed because it is unmaintained"; # added 2024-08-30
   mrkd = throw "mrkd has been promoted to a top-level attribute name: `pkgs.mrkd`"; # added 2023-08-01
   multi_key_dict = multi-key-dict; # added 2023-11-05
+  mutag = throw "mutag has been removed because it is unmaintained since 2018"; # added 2025-05-25
   mutmut = throw "mutmut has been promoted to a top-level attribute name: `pkgs.mutmut`"; # added 2022-10-02
   n3fit = throw "n3fit has been removed since it relies on a dependency that was removed"; # added 2024-08-24
   nbmerge = throw "nbmerge has moved to pkgs.nbmerge"; # added 2024-07-05
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7517bfd26122..dbf19b1b4b38 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9320,8 +9320,6 @@ self: super: with self; {
 
   musicbrainzngs = callPackage ../development/python-modules/musicbrainzngs { };
 
-  mutag = callPackage ../development/python-modules/mutag { };
-
   mutagen = callPackage ../development/python-modules/mutagen { };
 
   mutatormath = callPackage ../development/python-modules/mutatormath { };
