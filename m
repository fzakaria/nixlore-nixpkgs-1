From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] iina: refactor stdenv -> stdenvNoCC
Date: Fri, 07 Jun 2024 10:50:34 +0000
Message-ID: <317983.patch.c0c00827fc53@nixpkgs.nixlore.dev>
In-Reply-To: <317983@nixpkgs.nixlore.dev>
References: <317983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317983/commits/c0c00827fc5380141d13840cdf25cad95d98d192
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Since no C compiler is needed, we should prefer stdenvNoCC

(cherry picked from commit f19a7101dec159bc0efa5fb875fc354272af0338)
---
 pkgs/by-name/ii/iina/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ii/iina/package.nix b/pkgs/by-name/ii/iina/package.nix
index 726c28f7d892..bb91238521ff 100644
--- a/pkgs/by-name/ii/iina/package.nix
+++ b/pkgs/by-name/ii/iina/package.nix
@@ -1,11 +1,11 @@
 { lib
 , fetchurl
-, stdenv
+, stdenvNoCC
 , undmg
 , nix-update-script
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "iina";
   version = "1.3.5";
 
