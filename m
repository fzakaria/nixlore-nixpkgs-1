From: "Mrmaxmeier" <Mrmaxmeier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bombsquad: update hashes for all platforms in updateScript
Date: Thu, 10 Dec 2026 10:05:30 +0000
Message-ID: <600263.patch.9fc539812274@nixpkgs.nixlore.dev>
In-Reply-To: <600263@nixpkgs.nixlore.dev>
References: <600263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600263/commits/9fc539812274b7bd89119ed3e3b21ae9b3fb8c36
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210100530.KdyK7DEiyGD1cQzjwGurEnTwmMVVpsaQ-VPPCMDW68s@z>

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/bo/bombsquad/package.nix | 73 +++++++++++++++++----------
 1 file changed, 46 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/bo/bombsquad/package.nix b/pkgs/by-name/bo/bombsquad/package.nix
index 096f56b6f1b8..216b0a0391f1 100644
--- a/pkgs/by-name/bo/bombsquad/package.nix
+++ b/pkgs/by-name/bo/bombsquad/package.nix
@@ -20,21 +20,26 @@
   copyDesktopItems,
   writeShellApplication,
   commandLineArgs ? "",
-  genericUpdater,
+  common-updater-scripts,
 }:
 let
+  archives = {
+    x86_64-linux = {
+      name = "BombSquad_Linux_x86_64";
+      hash = "sha256-7Y29LfPD5xbnmtCscfo7i03QgAnSPGI9WSR1pwBb8kg=";
+    };
+    aarch64-linux = {
+      name = "BombSquad_Linux_Arm64";
+      hash = "sha256-wToTflonUCtZrP5/zYB/6axTBzTkx1W2ZsW9dRtIJ94=";
+    };
+  };
+
   archive =
-    {
-      x86_64-linux = {
-        name = "BombSquad_Linux_x86_64";
-        hash = "sha256-7Y29LfPD5xbnmtCscfo7i03QgAnSPGI9WSR1pwBb8kg=";
-      };
-      aarch64-linux = {
-        name = "BombSquad_Linux_Arm64";
-        hash = "sha256-wToTflonUCtZrP5/zYB/6axTBzTkx1W2ZsW9dRtIJ94=";
-      };
-    }
-    .${stdenv.targetPlatform.system} or (throw "${stdenv.targetPlatform.system} is unsupported.");
+    archives.${stdenv.targetPlatform.system}
+      or (throw "${stdenv.targetPlatform.system} is unsupported.");
+
+  archiveUrl =
+    name: version: "https://files.ballistica.net/bombsquad/builds/old/${name}_${version}.tar.gz";
 
   bombsquadIcon = fetchurl {
     url = "https://files.ballistica.net/bombsquad/promo/BombSquadIcon.png";
@@ -50,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.8.6";
 
   src = fetchurl {
-    url = "https://files.ballistica.net/bombsquad/builds/old/${archive.name}_${finalAttrs.version}.tar.gz";
+    url = archiveUrl archive.name finalAttrs.version;
     inherit (archive) hash;
   };
 
@@ -108,21 +113,35 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = genericUpdater {
-    versionLister = lib.getExe (writeShellApplication {
-      name = "bombsquad-versionLister";
-      runtimeInputs = [
-        curl
-        gnugrep
-        gnused
-      ];
-      text = ''
+  # Each platform has its own tarball, so prefetch every one of them instead of
+  # letting update-source-version build the (foreign-platform) fetcher.
+  passthru.updateScript = lib.getExe (writeShellApplication {
+    name = "bombsquad-update";
+    runtimeInputs = [
+      curl
+      gnugrep
+      gnused
+      common-updater-scripts
+    ];
+    text = ''
+      version=$(
         curl -sL "https://files.ballistica.net/bombsquad/builds/CHANGELOG.md" \
-            | grep -oP '^### \K\d+\.\d+\.\d+' \
-            | sed -n 2p
-      '';
-    });
-  };
+          | grep -oP '^### \K\d+\.\d+\.\d+' \
+          | sed -n 2p
+      )
+
+      if [[ "$version" == "${finalAttrs.version}" ]]; then
+        echo "bombsquad is already up to date at $version"
+        exit 0
+      fi
+
+      ${lib.concatMapAttrsStringSep "\n" (system: { name, ... }: ''
+        hash=$(nix-prefetch-url --type sha256 "${archiveUrl name "$version"}")
+        hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$hash")
+        update-source-version bombsquad "$version" "$hash" --system=${system} --ignore-same-version
+      '') archives}
+    '';
+  });
 
   meta = {
     description = "Free, multiplayer, arcade-style game for up to eight players that combines elements of fighting games and first-person shooters (FPS)";
