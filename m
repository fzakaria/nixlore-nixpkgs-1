From: "Martin Schwaighofer" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/33] rocmPackages: remove version checks from update scripts
Date: Sat, 10 Feb 2024 19:13:51 +0000
Message-ID: <287846.patch.e68d1f513b1c@nixpkgs.nixlore.dev>
In-Reply-To: <287846@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846/commits/e68d1f513b1c3e86e1d759bdd8caed87d512f29b
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script for hsa-amd-aqlprofile-bin did not work.
It fails to update the source URL and hash.
---
 .../rocm-modules/6/hsa-amd-aqlprofile-bin/update.nix         | 5 -----
 pkgs/development/rocm-modules/6/update.nix                   | 5 -----
 2 files changed, 10 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/hsa-amd-aqlprofile-bin/update.nix b/pkgs/development/rocm-modules/6/hsa-amd-aqlprofile-bin/update.nix
index bbde07ae9a98..881f3706b946 100644
--- a/pkgs/development/rocm-modules/6/hsa-amd-aqlprofile-bin/update.nix
+++ b/pkgs/development/rocm-modules/6/hsa-amd-aqlprofile-bin/update.nix
@@ -39,11 +39,6 @@ let
     version="$(echo $extVersion | sed "s/0/./1" | sed "s/0/./1")"
     IFS='.' read -a version_arr <<< "$version"
 
-    if (( ''${version_arr[0]} > 5 )); then
-      echo "'rocmPackages_5.${prefix}-bin' is already at it's maximum allowed version.''\nAny further upgrades should go into 'rocmPackages_X.${prefix}-bin'." 1>&2
-      exit 1
-    fi
-
     if (( ''${#extVersion} == 5 )); then
       repoVersion="$version"
 
diff --git a/pkgs/development/rocm-modules/6/update.nix b/pkgs/development/rocm-modules/6/update.nix
index ebf21b8f15a7..e20697675c11 100644
--- a/pkgs/development/rocm-modules/6/update.nix
+++ b/pkgs/development/rocm-modules/6/update.nix
@@ -23,11 +23,6 @@ let
 
     IFS='.' read -a version_arr <<< "$version"
 
-    if (( ''${version_arr[0]} > 5 )); then
-      echo "'rocmPackages_5.${pname}' is already at it's maximum allowed version.''\nAny further upgrades should go into 'rocmPackages_X.${pname}'." 1>&2
-      exit 1
-    fi
-
     if [ "''${#version_arr[*]}" == 2 ]; then
       version="''${version}.0"
     fi
