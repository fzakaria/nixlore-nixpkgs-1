From: "Vincent Vanlaer" <vincent.vanlaer@skynet.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] numad: enable unstableGitUpdater
Date: Mon, 27 May 2024 19:25:35 +0000
Message-ID: <315168.patch.c80da242e456@nixpkgs.nixlore.dev>
In-Reply-To: <315168@nixpkgs.nixlore.dev>
References: <315168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315168/commits/c80da242e456b7fbdf87dfd46bb615d1683d0c57
X-GitHub-Login: VincentVanlaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream repository doesn't have tags, so the base version is "0".
---
 pkgs/os-specific/linux/numad/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/numad/default.nix b/pkgs/os-specific/linux/numad/default.nix
index cd3ea8a3678e..7554aab9f374 100644
--- a/pkgs/os-specific/linux/numad/default.nix
+++ b/pkgs/os-specific/linux/numad/default.nix
@@ -1,8 +1,8 @@
-{ lib, stdenv, fetchgit }:
+{ lib, stdenv, fetchgit, unstableGitUpdater }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "numad";
-  version = "1.0.0";
+  version = "0-unstable-2023-09-06";
 
   src = fetchgit {
     url = "https://pagure.io/numad.git";
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "prefix=$(out)" ];
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = with lib; {
     description = "A user-level daemon that monitors NUMA topology and processes resource consumption to facilitate good NUMA resource access";
     mainProgram = "numad";
