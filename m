From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cc-wrapper: Resolve mktemp and rm path statically
Date: Fri, 01 Dec 2023 01:52:59 +0000
Message-ID: <271339.patch.baa7dfd14770@nixpkgs.nixlore.dev>
In-Reply-To: <271339@nixpkgs.nixlore.dev>
References: <271339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271339/commits/baa7dfd14770b14a8d22e619cbf90a948bb6f7c0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, mktemp (and rm) from the host environment is picked up.
This may result in mktemp behaving differently (on darwin) or mktemp / rm not being found at all.

Adapted from:

  https://github.com/NixOS/nixpkgs/pull/271159/commits/77c5993a69c42a6ebe8d97873bb17eb8aba58dc8

Co-Authored-By: Malte Poll <1780588+malt3@users.noreply.github.com>
---
 pkgs/build-support/cc-wrapper/cc-wrapper.nix | 5 +++--
 pkgs/build-support/cc-wrapper/default.nix    | 2 +-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.nix b/pkgs/build-support/cc-wrapper/cc-wrapper.nix
index 246174d34c21..f5e9cc8ac640 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.nix
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , writeScript
+, coreutils
 }:
 
 writeScript "cc-wrapper.sh" ''
@@ -252,8 +253,8 @@ if [[ -e @out@/nix-support/cc-wrapper-hook ]]; then
 fi
 
 if (( "''${NIX_CC_USE_RESPONSE_FILE:-@use_response_file_by_default@}" >= 1 )); then
-    responseFile=$(mktemp "''${TMPDIR:-/tmp}/cc-params.XXXXXX")
-    trap 'rm -f -- "$responseFile"' EXIT
+    responseFile=$(${coreutils}/bin/mktemp "''${TMPDIR:-/tmp}/cc-params.XXXXXX")
+    trap '${coreutils}/bin/rm -f -- "$responseFile"' EXIT
     printf "%q\n" \
        ''${extraBefore+"''${extraBefore[@]}"} \
        ''${params+"''${params[@]}"} \
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 13fa88433096..57abd2d00240 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -284,7 +284,7 @@ stdenv.mkDerivation {
 
   # callPackage not used because cc-wrapper is part of the stdenv
   # bootstrap; careful control of inputs is necessary
-  wrapper = import ./cc-wrapper.nix { inherit lib stdenv writeScript; };
+  wrapper = import ./cc-wrapper.nix { inherit lib stdenv writeScript coreutils; };
 
   installPhase =
     ''
