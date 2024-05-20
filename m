From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] stats: refactor updateScript
Date: Mon, 20 May 2024 19:34:52 +0000
Message-ID: <313217.patch.53081d312162@nixpkgs.nixlore.dev>
In-Reply-To: <313217@nixpkgs.nixlore.dev>
References: <313217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313217/commits/53081d312162fd5fa32cb98b61ad333bfca95cf2
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stats/package.nix | 20 ++------------------
 1 file changed, 2 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
index bdd58b2d8e78..0d8918653254 100644
--- a/pkgs/by-name/st/stats/package.nix
+++ b/pkgs/by-name/st/stats/package.nix
@@ -3,10 +3,7 @@
   stdenvNoCC,
   fetchurl,
   undmg,
-  writeShellApplication,
-  curl,
-  jq,
-  common-updater-scripts,
+  nix-update-script,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -31,20 +28,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = lib.getExe (writeShellApplication {
-    name = "stats-update-script";
-    runtimeInputs = [
-      curl
-      jq
-      common-updater-scripts
-    ];
-    text = ''
-      set -euo pipefail
-      url="$(curl --silent "https://api.github.com/repos/exelban/stats/tags?per_page=1")"
-      version="$(echo "$url" | jq -r '.[0].name' | cut -c 2-)"
-      update-source-version stats "$version" --file=./pkgs/by-name/st/stats/package.nix
-    '';
-  });
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "macOS system monitor in your menu bar";
