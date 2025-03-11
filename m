From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] nexusmods-app: use nix-update-script
Date: Tue, 11 Mar 2025 14:37:39 +0000
Message-ID: <388989.patch.c2e511c47131@nixpkgs.nixlore.dev>
In-Reply-To: <388989@nixpkgs.nixlore.dev>
References: <388989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388989/commits/c2e511c47131440fff1d1c1082a25a6feb5dbcd0
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nexusmods-app/package.nix | 3 ++-
 pkgs/by-name/ne/nexusmods-app/update.bash | 9 ---------
 2 files changed, 2 insertions(+), 10 deletions(-)
 delete mode 100755 pkgs/by-name/ne/nexusmods-app/update.bash

diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
index 8278059128b8..d49e972513cc 100644
--- a/pkgs/by-name/ne/nexusmods-app/package.nix
+++ b/pkgs/by-name/ne/nexusmods-app/package.nix
@@ -11,6 +11,7 @@
   makeFontsConf,
   runCommand,
   xdg-utils,
+  nix-update-script,
   pname ? "nexusmods-app",
 }:
 let
@@ -181,7 +182,7 @@ buildDotnetModule (finalAttrs: {
           NexusMods.App list-tools
         '';
       };
-    updateScript = ./update.bash;
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/by-name/ne/nexusmods-app/update.bash b/pkgs/by-name/ne/nexusmods-app/update.bash
deleted file mode 100755
index fac4a04e422a..000000000000
--- a/pkgs/by-name/ne/nexusmods-app/update.bash
+++ /dev/null
@@ -1,9 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i bash -p nix-update
-#shellcheck shell=bash
-
-set -o errexit -o nounset -o pipefail
-
-package=nexusmods-app
-nix-update "$package"
-"$(nix-build --attr "$package".fetch-deps --no-out-link)"
