From: "Gerg-L" <GregLeyda@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] r2modman: bump electron
Date: Sun, 10 Dec 2023 22:56:12 +0000
Message-ID: <273430.patch.ba4dc7cb0559@nixpkgs.nixlore.dev>
In-Reply-To: <273430@nixpkgs.nixlore.dev>
References: <273430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273430/commits/ba4dc7cb0559a383bb1966804d2c94a0924cfa57
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

set meta.mainProgram

use lib.getExe
---
 pkgs/games/r2modman/default.nix | 3 ++-
 pkgs/top-level/all-packages.nix | 3 +--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/r2modman/default.nix b/pkgs/games/r2modman/default.nix
index 72e3027be6b3..27186def6e98 100644
--- a/pkgs/games/r2modman/default.nix
+++ b/pkgs/games/r2modman/default.nix
@@ -83,7 +83,7 @@ stdenv.mkDerivation rec {
       done
     )
 
-    makeWrapper '${electron}/bin/electron' "$out/bin/r2modman" \
+    makeWrapper '${lib.getExe electron}' "$out/bin/r2modman" \
       --inherit-argv0 \
       --add-flags "$out/share/r2modman" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
@@ -114,5 +114,6 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     maintainers = with maintainers; [ aidalgol huantian ];
     inherit (electron.meta) platforms;
+    mainProgram = "r2modman";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 56dda5d65909..5827a0ddbf2c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38279,8 +38279,7 @@ with pkgs;
   r2mod_cli = callPackage ../games/r2mod_cli { };
 
   r2modman = callPackage ../games/r2modman {
-    # Electron 26 has regressions making applications unusable.
-    electron = electron_25;
+    electron = electron_27;
   };
 
   racer = callPackage ../games/racer { };
