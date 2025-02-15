From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] plausible: simplify update script
Date: Sat, 15 Feb 2025 15:44:36 +0000
Message-ID: <382345.patch.9ce2c657ebb7@nixpkgs.nixlore.dev>
In-Reply-To: <382345@nixpkgs.nixlore.dev>
References: <382345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382345/commits/9ce2c657ebb75ac888c69204d68ad648affbb33f
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/plausible/default.nix | 22 ++++++++++++++++++---
 pkgs/servers/web-apps/plausible/update.sh   | 14 -------------
 2 files changed, 19 insertions(+), 17 deletions(-)
 delete mode 100755 pkgs/servers/web-apps/plausible/update.sh

diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
index 5ccaa0fa9566..64e8e0ccb6d8 100644
--- a/pkgs/servers/web-apps/plausible/default.nix
+++ b/pkgs/servers/web-apps/plausible/default.nix
@@ -8,6 +8,7 @@
   runCommand,
   nixosTests,
   npm-lockfile-fix,
+  nix-update-script,
   brotli,
   tailwindcss_3,
   esbuild,
@@ -91,7 +92,9 @@ let
     };
   };
 
-  patchedMixFodDeps = runCommand mixFodDeps.name { } ''
+  patchedMixFodDeps = runCommand mixFodDeps.name {
+    inherit (mixFodDeps) hash;
+  } ''
     mkdir $out
     cp -r --no-preserve=mode ${mixFodDeps}/. $out
 
@@ -125,8 +128,21 @@ beamPackages.mixRelease rec {
     tests = {
       inherit (nixosTests) plausible;
     };
-    updateScript = ./update.sh;
-    inherit assets tracker;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "-s"
+        "tracker"
+        "-s"
+        "assets"
+        "-s"
+        "mjmlNif"
+      ];
+    };
+    inherit
+      assets
+      tracker
+      mjmlNif
+      ;
   };
 
   env = {
diff --git a/pkgs/servers/web-apps/plausible/update.sh b/pkgs/servers/web-apps/plausible/update.sh
deleted file mode 100755
index 55ce280a5926..000000000000
--- a/pkgs/servers/web-apps/plausible/update.sh
+++ /dev/null
@@ -1,14 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nix-update jq elixir npm-lockfile-fix nixfmt-rfc-style
-
-set -euxo pipefail
-
-nix-update plausible
-
-version="$(nix-instantiate -A plausible.version --eval --json | jq -r)"
-source_url="$(nix-instantiate -A plausible.src.url --eval --json | jq -r)"
-
-nix-update --url "$source_url" --version "$version" plausible.tracker
-nix-update --url "$source_url" --version "$version" plausible.assets
-
-
