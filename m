From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] famistudio: simpler update script
Date: Fri, 20 Dec 2024 12:59:47 +0000
Message-ID: <366804.patch.5a7454f56436@nixpkgs.nixlore.dev>
In-Reply-To: <366804@nixpkgs.nixlore.dev>
References: <366804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366804/commits/5a7454f56436e7250d7126a2eb376c6e3f918d90
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/famistudio/package.nix |  7 ++++++-
 pkgs/by-name/fa/famistudio/update.sh   | 23 -----------------------
 2 files changed, 6 insertions(+), 24 deletions(-)
 delete mode 100755 pkgs/by-name/fa/famistudio/update.sh

diff --git a/pkgs/by-name/fa/famistudio/package.nix b/pkgs/by-name/fa/famistudio/package.nix
index ea767ab610d6..7b3e14abe957 100644
--- a/pkgs/by-name/fa/famistudio/package.nix
+++ b/pkgs/by-name/fa/famistudio/package.nix
@@ -13,6 +13,8 @@
   openal,
   portaudio,
   rtmidi,
+  _experimental-update-script-combinators,
+  gitUpdater,
 }:
 
 let
@@ -152,7 +154,10 @@ buildDotnetModule (finalAttrs: {
       --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
   '';
 
-  passthru.updateScript = ./update.sh;
+  passthru.updateScript = _experimental-update-script-combinators.sequence [
+    (gitUpdater { }).command
+    (finalAttrs.passthru.fetch-deps)
+  ];
 
   meta = {
     homepage = "https://famistudio.org/";
diff --git a/pkgs/by-name/fa/famistudio/update.sh b/pkgs/by-name/fa/famistudio/update.sh
deleted file mode 100755
index 15657955c025..000000000000
--- a/pkgs/by-name/fa/famistudio/update.sh
+++ /dev/null
@@ -1,23 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq common-updater-scripts
-set -eo pipefail
-
-cd "$(dirname "${BASH_SOURCE[0]}")"
-
-deps_file="$(realpath "./deps.nix")"
-
-new_version="$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
-    -s "https://api.github.com/repos/BleuBleu/FamiStudio/releases?per_page=1" | jq -r '.[0].tag_name')"
-old_version="$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./default.nix)"
-if [[ "$new_version" == "$old_version" ]]; then
-    echo "Up to date"
-    exit 0
-fi
-
-cd ../../../..
-
-if [[ "$1" != "--deps-only" ]]; then
-    update-source-version famistudio "$new_version"
-fi
-
-$(nix-build . -A famistudio.fetch-deps --no-out-link) "$deps_file"
