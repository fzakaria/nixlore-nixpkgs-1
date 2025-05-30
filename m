From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/74] metis: fix hand-rolled Config target name to match upstream's real metis target
Date: Fri, 30 May 2025 07:00:05 +0000
Message-ID: <412266.patch.fcced975b123@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/fcced975b123829f791629ca7159ec0a7ca71a8e
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our hand-written MetisConfig.cmake.in exported METIS::METIS (all caps),
but METIS' own CMakeLists.txt names the real library target lowercase
(add_library(metis ...)), so a real upstream find_package(METIS) export
(now proposed upstream) would produce METIS::metis instead. Match that
idiomatic, correct naming here too, and update symforce's consumption
of it to match.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/me/metis/cmake/MetisConfig.cmake.in     | 6 +++---
 pkgs/by-name/me/metis/package.nix                    | 5 +++--
 pkgs/development/python-modules/symforce/default.nix | 4 ++--
 3 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/me/metis/cmake/MetisConfig.cmake.in b/pkgs/by-name/me/metis/cmake/MetisConfig.cmake.in
index c264f932d4da..e4480af10946 100644
--- a/pkgs/by-name/me/metis/cmake/MetisConfig.cmake.in
+++ b/pkgs/by-name/me/metis/cmake/MetisConfig.cmake.in
@@ -9,9 +9,9 @@
 # it doesn't need to be: it only ever describes this exact build's own
 # outputs.
 
-if(NOT TARGET METIS::METIS)
-  add_library(METIS::METIS UNKNOWN IMPORTED)
-  set_target_properties(METIS::METIS PROPERTIES
+if(NOT TARGET METIS::metis)
+  add_library(METIS::metis UNKNOWN IMPORTED)
+  set_target_properties(METIS::metis PROPERTIES
     IMPORTED_LOCATION "@out@/lib/libmetis@libSuffix@"
     INTERFACE_INCLUDE_DIRECTORIES "@out@/include"
     # METIS' own programs/CMakeLists.txt links its executables against
diff --git a/pkgs/by-name/me/metis/package.nix b/pkgs/by-name/me/metis/package.nix
index dd301cd6d479..75af059aa029 100644
--- a/pkgs/by-name/me/metis/package.nix
+++ b/pkgs/by-name/me/metis/package.nix
@@ -54,8 +54,9 @@ stdenv.mkDerivation (finalAttrs: {
   # (just a bare `install(TARGETS metis ...)`, no `install(EXPORT ...)` and
   # no Config.cmake of any kind), so `find_package(METIS)` can't find this
   # package from any consumer. Write one by hand describing the library and
-  # headers this derivation already installs, as a `METIS::METIS` imported
-  # target (the name/case consumers like symforce look for).
+  # headers this derivation already installs, as a `METIS::metis` imported
+  # target (matching the real `metis` target name METIS' own
+  # add_library(metis ...) call uses, kept lowercase as upstream has it).
   postInstall =
     let
       libSuffix =
diff --git a/pkgs/development/python-modules/symforce/default.nix b/pkgs/development/python-modules/symforce/default.nix
index b625b47c976f..a6455b8eb0c6 100644
--- a/pkgs/development/python-modules/symforce/default.nix
+++ b/pkgs/development/python-modules/symforce/default.nix
@@ -53,9 +53,9 @@ buildPythonPackage rec {
         # Downstream (e.g. symforce_cholesky below) links against a plain
         # "metis" target, matching the name METIS'"'"'s own CMakeLists.txt
         # gives it when built via the FetchContent path this replaces; alias
-        # that name to the METIS::METIS imported target find_package() gives
+        # that name to the METIS::metis imported target find_package() gives
         # us so the rest of this file does not need to change.
-        add_library(metis ALIAS METIS::METIS)
+        add_library(metis ALIAS METIS::metis)
       endfunction()
       function(hacky_mchackface)'
   '';
