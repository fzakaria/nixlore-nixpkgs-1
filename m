From: "Vincent Vanlaer" <vincent.vanlaer@skynet.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] numad: set base version to 0.5 using tag converter
Date: Mon, 27 May 2024 19:25:36 +0000
Message-ID: <315168.patch.24fbb752bfdf@nixpkgs.nixlore.dev>
In-Reply-To: <315168@nixpkgs.nixlore.dev>
References: <315168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315168/commits/24fbb752bfdf58db65f6fda32b9620426fbe2647
X-GitHub-Login: VincentVanlaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the upstream repository doesn't have any tags set, the
unstable git updater will use 0 as a base version.
---
 pkgs/os-specific/linux/numad/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/numad/default.nix b/pkgs/os-specific/linux/numad/default.nix
index 7554aab9f374..8ac0ac8b3183 100644
--- a/pkgs/os-specific/linux/numad/default.nix
+++ b/pkgs/os-specific/linux/numad/default.nix
@@ -1,8 +1,8 @@
-{ lib, stdenv, fetchgit, unstableGitUpdater }:
+{ lib, stdenv, fetchgit, unstableGitUpdater, writeShellScript }:
 
 stdenv.mkDerivation {
   pname = "numad";
-  version = "0-unstable-2023-09-06";
+  version = "0.5-unstable-2023-09-06";
 
   src = fetchgit {
     url = "https://pagure.io/numad.git";
@@ -16,7 +16,13 @@ stdenv.mkDerivation {
 
   makeFlags = [ "prefix=$(out)" ];
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = unstableGitUpdater {
+    tagConverter = writeShellScript "tagConverter" ''
+      read tag
+      test "$tag" = "0" \
+        && tag=0.5; echo "$tag"
+    '';
+  };
 
   meta = with lib; {
     description = "A user-level daemon that monitors NUMA topology and processes resource consumption to facilitate good NUMA resource access";
