From: "Farid Zakaria" <farid.m.zakaria@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-chrome: disable update notification
Date: Wed, 04 Sep 2024 20:59:44 +0000
Message-ID: <339624.patch.352867e2ed15@nixpkgs.nixlore.dev>
In-Reply-To: <339624@nixpkgs.nixlore.dev>
References: <339624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339624/commits/352867e2ed15f032da4d0ff8cc2dd59b0d14dae9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add default commandLineArgs that disable update notification.
We can't update through the update mechanism so just disable by default
the notification.

(cherry picked from commit 19bd18f2355421d688899633b2cd628fa3766f05)
---
 pkgs/by-name/go/google-chrome/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 259faa533701..5165345abb08 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -243,7 +243,13 @@ let
         --prefix XDG_DATA_DIRS   : "$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH:${addOpenGLRunpath.driverLink}/share" \
         --set CHROME_WRAPPER  "google-chrome-$dist" \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
-        --add-flags ${lib.escapeShellArg commandLineArgs}
+        --add-flags ${
+          lib.concatStringsSep " " [
+            (lib.escapeShellArg commandLineArgs)
+            # Disables auto updates and browser outdated popup
+            "--simulate-outdated-no-au='Tue, 31 Dec 2099 23:59:59 GMT'"
+          ]
+        }
 
       for elf in $out/share/google/$appname/{chrome,chrome-sandbox,chrome_crashpad_handler}; do
         patchelf --set-rpath $rpath $elf
@@ -283,7 +289,13 @@ let
 
       mkdir -p $out/bin
       makeWrapper $out/Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome $out/bin/google-chrome-stable \
-        --add-flags ${lib.escapeShellArg commandLineArgs}
+        --add-flags ${
+          lib.concatStringsSep " " [
+            (lib.escapeShellArg commandLineArgs)
+            # Disables auto updates and browser outdated popup
+            "--simulate-outdated-no-au='Tue, 31 Dec 2099 23:59:59 GMT'"
+          ]
+        }
 
       runHook postInstall
     '';
