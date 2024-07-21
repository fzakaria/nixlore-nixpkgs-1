From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ghc: update gnu config scripts
Date: Sun, 21 Jul 2024 00:41:18 +0000
Message-ID: <328785.patch.70d496510011@nixpkgs.nixlore.dev>
In-Reply-To: <328785@nixpkgs.nixlore.dev>
References: <328785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328785/commits/70d496510011d2aefb31bb660e214ae9084a36bd
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/8.10.7-binary.nix  | 5 ++++-
 pkgs/development/compilers/ghc/8.6.5-binary.nix   | 5 ++++-
 pkgs/development/compilers/ghc/9.2.4-binary.nix   | 5 ++++-
 pkgs/development/compilers/ghc/9.6.3-binary.nix   | 5 ++++-
 pkgs/development/compilers/ghc/common-hadrian.nix | 4 ++++
 5 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/ghc/8.10.7-binary.nix b/pkgs/development/compilers/ghc/8.10.7-binary.nix
index cec1ad261e8b..cad860cccdcd 100644
--- a/pkgs/development/compilers/ghc/8.10.7-binary.nix
+++ b/pkgs/development/compilers/ghc/8.10.7-binary.nix
@@ -7,6 +7,7 @@
 , coreutils
 , rcodesign
 , targetPackages
+, updateAutotoolsGnuConfigScriptsHook
 
   # minimal = true; will remove files that aren't strictly necessary for
   # regular builds and GHC bootstrapping.
@@ -204,7 +205,9 @@ stdenv.mkDerivation rec {
   #           https://gitlab.haskell.org/ghc/ghc/-/issues/20059
   #       and update this comment accordingly.
 
-  nativeBuildInputs = [ perl ]
+  # updateAutotoolsGnuConfigScriptsHook is necessary to build on native FreeBSD pending inclusion of
+  # https://git.savannah.gnu.org/cgit/config.git/commit/?id=e4786449e1c26716e3f9ea182caf472e4dbc96e0
+  nativeBuildInputs = [ perl updateAutotoolsGnuConfigScriptsHook ]
     # Upstream binaries may not be linker-signed, which invalidates their signatures
     # because `install_name_tool` will only replace a signature if it is both
     # an ad hoc signature and the signature is flagged as linker-signed.
diff --git a/pkgs/development/compilers/ghc/8.6.5-binary.nix b/pkgs/development/compilers/ghc/8.6.5-binary.nix
index d66f47b661a5..77b1c39950f6 100644
--- a/pkgs/development/compilers/ghc/8.6.5-binary.nix
+++ b/pkgs/development/compilers/ghc/8.6.5-binary.nix
@@ -4,6 +4,7 @@
 , llvmPackages
 , coreutils
 , targetPackages
+, updateAutotoolsGnuConfigScriptsHook
 }:
 
 # Prebuilt only does native
@@ -79,7 +80,9 @@ stdenv.mkDerivation rec {
   }.${stdenv.hostPlatform.system}
     or (throw "cannot bootstrap GHC on this platform"));
 
-  nativeBuildInputs = [ perl ];
+  # updateAutotoolsGnuConfigScriptsHook is necessary to build on native FreeBSD pending inclusion of
+  # https://git.savannah.gnu.org/cgit/config.git/commit/?id=e4786449e1c26716e3f9ea182caf472e4dbc96e0
+  nativeBuildInputs = [ perl updateAutotoolsGnuConfigScriptsHook ];
 
   # Cannot patchelf beforehand due to relative RPATHs that anticipate
   # the final install location/
diff --git a/pkgs/development/compilers/ghc/9.2.4-binary.nix b/pkgs/development/compilers/ghc/9.2.4-binary.nix
index 8a3c4baa2cce..70a22d7d1ae0 100644
--- a/pkgs/development/compilers/ghc/9.2.4-binary.nix
+++ b/pkgs/development/compilers/ghc/9.2.4-binary.nix
@@ -6,6 +6,7 @@
 , llvmPackages
 , coreutils
 , targetPackages
+, updateAutotoolsGnuConfigScriptsHook
 
   # minimal = true; will remove files that aren't strictly necessary for
   # regular builds and GHC bootstrapping.
@@ -189,7 +190,9 @@ stdenv.mkDerivation rec {
 
   src = fetchurl binDistUsed.src;
 
-  nativeBuildInputs = [ perl ];
+  # updateAutotoolsGnuConfigScriptsHook is necessary to build on native FreeBSD pending inclusion of
+  # https://git.savannah.gnu.org/cgit/config.git/commit/?id=e4786449e1c26716e3f9ea182caf472e4dbc96e0
+  nativeBuildInputs = [ perl updateAutotoolsGnuConfigScriptsHook ];
 
   # Set LD_LIBRARY_PATH or equivalent so that the programs running as part
   # of the bindist installer can find the libraries they expect.
diff --git a/pkgs/development/compilers/ghc/9.6.3-binary.nix b/pkgs/development/compilers/ghc/9.6.3-binary.nix
index d67e9f47ac48..91375690beb8 100644
--- a/pkgs/development/compilers/ghc/9.6.3-binary.nix
+++ b/pkgs/development/compilers/ghc/9.6.3-binary.nix
@@ -5,6 +5,7 @@
 , llvmPackages
 , coreutils
 , targetPackages
+, updateAutotoolsGnuConfigScriptsHook
 
   # minimal = true; will remove files that aren't strictly necessary for
   # regular builds and GHC bootstrapping.
@@ -172,7 +173,9 @@ stdenv.mkDerivation rec {
 
   src = fetchurl binDistUsed.src;
 
-  nativeBuildInputs = [ perl ];
+  # updateAutotoolsGnuConfigScriptsHook is necessary to build on native FreeBSD pending inclusion of
+  # https://git.savannah.gnu.org/cgit/config.git/commit/?id=e4786449e1c26716e3f9ea182caf472e4dbc96e0
+  nativeBuildInputs = [ perl updateAutotoolsGnuConfigScriptsHook ];
 
   # Set LD_LIBRARY_PATH or equivalent so that the programs running as part
   # of the bindist installer can find the libraries they expect.
diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 9def6a32857d..a96f05d77772 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -30,6 +30,7 @@
 , autoSignDarwinBinariesHook
 , bash
 , srcOnly
+, updateAutotoolsGnuConfigScriptsHook
 
 , libiconv ? null, ncurses
 , glibcLocales ? null
@@ -477,6 +478,9 @@ stdenv.mkDerivation ({
   dontAddExtraLibs = true;
 
   nativeBuildInputs = [
+    # updateAutotoolsGnuConfigScriptsHook is necessary to build on native FreeBSD pending inclusion of
+    # https://git.savannah.gnu.org/cgit/config.git/commit/?id=e4786449e1c26716e3f9ea182caf472e4dbc96e0
+    updateAutotoolsGnuConfigScriptsHook
     perl ghc hadrian bootPkgs.alex bootPkgs.happy bootPkgs.hscolour
     # autoconf and friends are necessary for hadrian to create the bindist
     autoconf automake m4
