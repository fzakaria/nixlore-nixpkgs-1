From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] nexusmods-app: use nix-update-script
Date: Thu, 13 Mar 2025 03:19:25 +0000
Message-ID: <389421.patch.181914d0a6d6@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/181914d0a6d662d6be8c00999d60f778c9338e1a
X-GitHub-Login: sandptel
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
