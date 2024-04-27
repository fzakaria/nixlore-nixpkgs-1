From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] unstableGitUpdater: Add option to run the tag through a converter program
Date: Sat, 27 Apr 2024 20:10:41 +0000
Message-ID: <307295.patch.bcbc98240d44@nixpkgs.nixlore.dev>
In-Reply-To: <307295@nixpkgs.nixlore.dev>
References: <307295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307295/commits/bcbc98240d442ee5e7dbd0422faa6f9207593f7a
X-GitHub-Login: WGUNDERWOOD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/common-updater/unstable-updater.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/common-updater/unstable-updater.nix b/pkgs/common-updater/unstable-updater.nix
index 91047e685531..696d8804c7a8 100644
--- a/pkgs/common-updater/unstable-updater.nix
+++ b/pkgs/common-updater/unstable-updater.nix
@@ -12,6 +12,7 @@
 , branch ? null
 , hardcodeZeroVersion ? false # Use a made-up version "0" instead of latest tag. Use when there is no previous release, or the project's tagging system is incompatible with what we expect from versions
 , tagPrefix ? "" # strip this prefix from a tag name
+, tagConverter ? null # A command to convert more complex tag formats. It receives the git tag via stdin and should convert it into x.y.z format to stdout
 , shallowClone ? true
 }:
 
@@ -23,6 +24,7 @@ let
     branch=""
     hardcode_zero_version=""
     tag_prefix=""
+    tag_converter=""
     shallow_clone=""
 
     while (( $# > 0 )); do
@@ -41,6 +43,9 @@ let
           --tag-prefix=*)
             tag_prefix="''${flag#*=}"
             ;;
+          --tag-converter=*)
+            tag_converter="''${flag#*=}"
+            ;;
           --shallow-clone)
             shallow_clone=1
             ;;
@@ -105,6 +110,9 @@ let
         if [[ -n "$tag_prefix" ]]; then
             last_tag="''${last_tag#$tag_prefix}"
         fi
+        if [[ -n "$tag_converter" ]]; then
+            last_tag="$(echo ''${last_tag#$tag_prefix} | ''${tag_converter})"
+        fi
         if [[ ! "$last_tag" =~ ^[[:digit:]] ]]; then
             echo "Last tag '$last_tag' (after removing prefix '$tag_prefix') does not start with a digit" > /dev/stderr
             exit 1
@@ -130,6 +138,8 @@ in
   "--tag-prefix=${tagPrefix}"
 ] ++ lib.optionals (branch != null) [
   "--branch=${branch}"
+] ++ lib.optionals (tagConverter != null) [
+  "--tag-converter=${tagConverter}"
 ] ++ lib.optionals hardcodeZeroVersion [
   "--hardcode-zero-version"
 ] ++ lib.optionals shallowClone [
