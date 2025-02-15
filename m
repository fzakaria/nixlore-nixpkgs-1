From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "tailwindcss_4: init at 4.0.6 (#380210)"
Date: Sat, 15 Feb 2025 18:41:54 +0000
Message-ID: <382388.patch.b75500d4113b@nixpkgs.nixlore.dev>
In-Reply-To: <382388@nixpkgs.nixlore.dev>
References: <382388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382388/commits/b75500d4113b98438ca0cb0faeba65512544248c
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4220d1333d6ccdf22cef1845b1dbc3faeb1c4254, reversing
changes made to 3082c71e8da4081bea00d655c5d2ff88a6ac3cb8.
---
 maintainers/maintainer-list.nix           |  5 --
 pkgs/by-name/ta/tailwindcss_4/package.nix | 64 -----------------------
 pkgs/by-name/ta/tailwindcss_4/update.sh   | 30 -----------
 3 files changed, 99 deletions(-)
 delete mode 100644 pkgs/by-name/ta/tailwindcss_4/package.nix
 delete mode 100755 pkgs/by-name/ta/tailwindcss_4/update.sh

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b463474ccab5..a438077c23d9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -574,11 +574,6 @@
     githubId = 2071575;
     name = "Adam C. Stephens";
   };
-  adamjhf = {
-    github = "adamjhf";
-    githubId = 50264672;
-    name = "Adam Freeth";
-  };
   adamt = {
     email = "mail@adamtulinius.dk";
     github = "adamtulinius";
diff --git a/pkgs/by-name/ta/tailwindcss_4/package.nix b/pkgs/by-name/ta/tailwindcss_4/package.nix
deleted file mode 100644
index 9dfc8a3967b7..000000000000
--- a/pkgs/by-name/ta/tailwindcss_4/package.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  runCommand,
-  tailwindcss_4,
-}:
-let
-  version = "4.0.6";
-  inherit (stdenv.hostPlatform) system;
-  throwSystem = throw "tailwindcss has not been packaged for ${system} yet.";
-
-  plat =
-    {
-      aarch64-darwin = "macos-arm64";
-      aarch64-linux = "linux-arm64";
-      x86_64-darwin = "macos-x64";
-      x86_64-linux = "linux-x64";
-    }
-    .${system} or throwSystem;
-
-  hash =
-    {
-      aarch64-darwin = "sha256-FopnfuGYBjjQkfPHdIWacpom9WsAVRwHPQ/14waWR7s=";
-      aarch64-linux = "sha256-y+9d53skmoSZPhbtk9vUkhKNzIE1A868Lnkw7Cot/PU=";
-      x86_64-darwin = "sha256-rFjaDtPjJO9W6G//7Uu5CJE+pB0sqLrMByC5pv4FA4E=";
-      x86_64-linux = "sha256-14EMXenpvPsKlnu5kebNu3MmfWwa7UYfAgEkh5EwVRM=";
-    }
-    .${system} or throwSystem;
-in
-stdenv.mkDerivation {
-  inherit version;
-  pname = "tailwindcss_4";
-
-  src = fetchurl {
-    url =
-      "https://github.com/tailwindlabs/tailwindcss/releases/download/v${version}/tailwindcss-" + plat;
-    inherit hash;
-  };
-
-  dontUnpack = true;
-  dontConfigure = true;
-  dontBuild = true;
-  dontFixup = true;
-
-  installPhase = ''
-    install -D $src $out/bin/tailwindcss
-  '';
-
-  passthru.tests.helptext = runCommand "tailwindcss-test-helptext" { } ''
-    ${tailwindcss_4}/bin/tailwindcss --help > $out
-  '';
-  passthru.updateScript = ./update.sh;
-
-  meta = with lib; {
-    description = "Command-line tool for the CSS framework with composable CSS classes, standalone v4 CLI";
-    homepage = "https://tailwindcss.com/blog/tailwindcss-v4";
-    license = licenses.mit;
-    sourceProvenance = [ sourceTypes.binaryNativeCode ];
-    maintainers = [ maintainers.adamjhf ];
-    mainProgram = "tailwindcss";
-    platforms = platforms.darwin ++ platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/ta/tailwindcss_4/update.sh b/pkgs/by-name/ta/tailwindcss_4/update.sh
deleted file mode 100755
index bcf057e6e9b9..000000000000
--- a/pkgs/by-name/ta/tailwindcss_4/update.sh
+++ /dev/null
@@ -1,30 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused jq nix-prefetch
-set -eou pipefail
-
-ROOT="$(dirname "$(readlink -f "$0")")"
-
-CURRENT_VERSION=$(nix-instantiate --eval --strict --json -A tailwindcss.version . | jq -r .)
-LATEST_VERSION=$(curl --fail --silent https://api.github.com/repos/tailwindlabs/tailwindcss/releases/latest | jq --raw-output .tag_name | sed 's/v//')
-sed -i "s/version = \".*\"/version = \"${LATEST_VERSION}\"/" "$ROOT/default.nix"
-
-if [ "$CURRENT_VERSION" = "$LATEST_VERSION" ]; then
-    echo "tailwindcss already at latest version $CURRENT_VERSION, exiting"
-    exit 0
-fi
-
-function updatePlatform() {
-    NIXPLAT=$1
-    TAILWINDPLAT=$2
-    echo "Updating tailwindcss for $NIXPLAT"
-
-    URL="https://github.com/tailwindlabs/tailwindcss/releases/download/v${LATEST_VERSION}/tailwindcss-${TAILWINDPLAT}"
-    HASH=$(nix hash to-sri --type sha256 "$(nix-prefetch-url --type sha256 "$URL")")
-
-    sed -i "s,$NIXPLAT = \"sha256.*\",$NIXPLAT = \"${HASH}\"," "$ROOT/default.nix"
-}
-
-updatePlatform aarch64-darwin macos-arm64
-updatePlatform aarch64-linux linux-arm64
-updatePlatform x86_64-darwin macos-x64
-updatePlatform x86_64-linux linux-x64
