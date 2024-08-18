From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] karabiner-elements: simplify updateScript
Date: Sun, 18 Aug 2024 22:55:37 +0000
Message-ID: <335700.patch.b941404ab94f@nixpkgs.nixlore.dev>
In-Reply-To: <335700@nixpkgs.nixlore.dev>
References: <335700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335700/commits/b941404ab94f4a96545957c2655caaf5b1ce591b
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/karabiner-elements/default.nix           |  3 ++-
 .../darwin/karabiner-elements/updater.sh            | 13 -------------
 2 files changed, 2 insertions(+), 14 deletions(-)
 delete mode 100755 pkgs/os-specific/darwin/karabiner-elements/updater.sh

diff --git a/pkgs/os-specific/darwin/karabiner-elements/default.nix b/pkgs/os-specific/darwin/karabiner-elements/default.nix
index 1d2d6834e0ed..d9c6360226dc 100644
--- a/pkgs/os-specific/darwin/karabiner-elements/default.nix
+++ b/pkgs/os-specific/darwin/karabiner-elements/default.nix
@@ -5,6 +5,7 @@
   cpio,
   xar,
   undmg,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -54,7 +55,7 @@ stdenv.mkDerivation rec {
     cp "$out/Library/Application Support/org.pqrs/Karabiner-Elements/package-version" "$out/Library/Application Support/org.pqrs/Karabiner-Elements/version"
   '';
 
-  passthru.updateScript = ./updater.sh;
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     changelog = "https://github.com/pqrs-org/Karabiner-Elements/releases/tag/v${version}";
diff --git a/pkgs/os-specific/darwin/karabiner-elements/updater.sh b/pkgs/os-specific/darwin/karabiner-elements/updater.sh
deleted file mode 100755
index eb0dd7b9ce5c..000000000000
--- a/pkgs/os-specific/darwin/karabiner-elements/updater.sh
+++ /dev/null
@@ -1,13 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts
-set -eo pipefail
-
-new_version="$(curl -s  "https://api.github.com/repos/pqrs-org/Karabiner-Elements/releases/latest" | jq -r '.tag_name | ltrimstr("v")')"
-old_version="$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./default.nix)"
-
-if [[ "$new_version" == "$old_version" ]]; then
-  echo "Already up to date!"
-  exit 0
-fi
-
-update-source-version karabiner-elements "${new_version}"
