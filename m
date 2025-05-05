From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cligh: drop
Date: Mon, 05 May 2025 15:41:38 +0000
Message-ID: <404403.patch.5232a0a33a44@nixpkgs.nixlore.dev>
In-Reply-To: <404403@nixpkgs.nixlore.dev>
References: <404403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404403/commits/5232a0a33a449fdfd9c797e06613aeb6b2351bdc
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream repo is removed and the nixpkgs package hasn't been touched since its inception in 2017
---
 .../tools/github/cligh/default.nix            | 42 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/development/tools/github/cligh/default.nix

diff --git a/pkgs/development/tools/github/cligh/default.nix b/pkgs/development/tools/github/cligh/default.nix
deleted file mode 100644
index c6ccd1588cea..000000000000
--- a/pkgs/development/tools/github/cligh/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPythonApplication,
-  pyxdg,
-  pygithub,
-}:
-
-buildPythonApplication rec {
-  pname = "cligh";
-  version = "0.3";
-
-  doCheck = false; # no tests
-
-  src = fetchFromGitHub {
-    owner = "CMB";
-    repo = "cligh";
-    rev = "v${version}";
-    sha256 = "0d1fd78rzl2n75xpmy1gnxh1shvcs4qm0j4qqszqvfriwkg2flxn";
-  };
-
-  propagatedBuildInputs = [
-    pyxdg
-    pygithub
-  ];
-
-  meta = with lib; {
-    homepage = "http://the-brannons.com/software/cligh.html";
-    description = "Simple command-line interface to the facilities of Github";
-    mainProgram = "cligh";
-    longDescription = ''
-      Cligh is a simple command-line interface to the facilities of GitHub.
-      It is written by Christopher Brannon chris@the-brannons.com. The
-      current version is 0.3, released July 23, 2016. This program is still
-      in the early stage of development. It is by no means feature-complete.
-      A friend and I consider it useful, but others may not.
-    '';
-    platforms = platforms.all;
-    license = licenses.bsd3;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index bbc45db63605..e6ab220f3b13 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -490,6 +490,7 @@ mapAliases {
   clang-tools_18 = llvmPackages_18.clang-tools; # Added 2024-04-22
   clang-tools_19 = llvmPackages_19.clang-tools; # Added 2024-08-21
 
+  cligh = throw "'cligh' has been removed since it was unmaintained and its upstream deleted"; # Added 2025-05-05
   cq-editor = throw "cq-editor has been removed, as it use a dependency that was disabled since python 3.8 and was last updated in 2021"; # Added 2024-05-13
 
   ### D ###
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d35d3f0b7e8..3c9ac09da01e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12711,8 +12711,6 @@ with pkgs;
     inherit (darwin) DarwinTools;
   };
 
-  cligh = python3Packages.callPackage ../development/tools/github/cligh { };
-
   clight = callPackage ../applications/misc/clight { };
 
   clight-gui = libsForQt5.callPackage ../applications/misc/clight/clight-gui.nix { };
