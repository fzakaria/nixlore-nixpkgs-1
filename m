From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadershark: simplify update script
Date: Thu, 07 Nov 2024 17:19:34 +0000
Message-ID: <354277.patch.63c0956f324a@nixpkgs.nixlore.dev>
In-Reply-To: <354277@nixpkgs.nixlore.dev>
References: <354277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354277/commits/63c0956f324a1b803c40fc2163e691240040d064
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/sh/shadershark/package.nix |  8 +++++++-
 pkgs/by-name/sh/shadershark/update.sh   | 14 --------------
 2 files changed, 7 insertions(+), 15 deletions(-)
 delete mode 100755 pkgs/by-name/sh/shadershark/update.sh

diff --git a/pkgs/by-name/sh/shadershark/package.nix b/pkgs/by-name/sh/shadershark/package.nix
index e27036575be7..20e5720c0590 100644
--- a/pkgs/by-name/sh/shadershark/package.nix
+++ b/pkgs/by-name/sh/shadershark/package.nix
@@ -9,6 +9,7 @@
 , imagemagick
 , makeWrapper
 , installShellFiles
+, genericUpdater
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -50,7 +51,12 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = [ ./update.sh finalAttrs.src.url ];
+  passthru.updateScript = genericUpdater {
+    rev-prefix = "v";
+    versionLister = ''
+     curl https://hg.globalcode.info/graphics/shader-shark/tags | grep 'class="list"' | sed 's;.*\/rev/\([^"]*\)[^$]*;\1;'
+    # ignore args'';
+  };
 
   meta = with lib; {
     mainProgram = "shader-shark";
diff --git a/pkgs/by-name/sh/shadershark/update.sh b/pkgs/by-name/sh/shadershark/update.sh
deleted file mode 100755
index 0bd125caac95..000000000000
--- a/pkgs/by-name/sh/shadershark/update.sh
+++ /dev/null
@@ -1,14 +0,0 @@
-#!/usr/bin/env nix-shell
-#! nix-shell -i bash -p curl common-updater-scripts
-
-set -e
-
-repo_url="$1"; shift
-
-data="$(curl "$repo_url/tags")"
-
-rev="$(echo "$data" | grep '/rev/v' | sed 's;.*/rev/v\([^"]*\)[^$]*;\1;' | head -n 1)"
-echo "new rev: $rev"
-
-update-source-version shadershark "$rev" \
-  --print-changes
