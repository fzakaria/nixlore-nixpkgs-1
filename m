From: "NeverBehave" <git@n4b5.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] add GApps hooks
Date: Mon, 06 Jan 2025 21:22:41 +0000
Message-ID: <371556.patch.ec9cfd46f1e9@nixpkgs.nixlore.dev>
In-Reply-To: <371556@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556/commits/ec9cfd46f1e9b59e9079296303ceeb1e29aaabfb
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wifiman/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wi/wifiman/package.nix b/pkgs/by-name/wi/wifiman/package.nix
index e9d50dc1a3c8..a01f22d5203e 100644
--- a/pkgs/by-name/wi/wifiman/package.nix
+++ b/pkgs/by-name/wi/wifiman/package.nix
@@ -15,6 +15,7 @@
   stdenv,
   webkitgtk_4_1,
   wirelesstools,
+  wrapGAppsHook3,
   xdg-utils,
 }:
 
@@ -31,14 +32,19 @@ stdenv.mkDerivation rec {
     autoPatchelfHook
     dpkg
     makeWrapper
+    wrapGAppsHook3
   ];
 
-  # Only libraries needed for autoPatchelfHook (the desktop binary links against these)
   buildInputs = [
+    glib-networking
     libayatana-appindicator
     webkitgtk_4_1
   ];
 
+  # We wrap wifiman-desktop manually below so we can merge gappsWrapperArgs
+  # with our own PATH/LD_LIBRARY_PATH prefixes in a single wrapProgram call.
+  dontWrapGApps = true;
+
   installPhase =
     let
       daemonPath = lib.makeBinPath [
@@ -113,8 +119,12 @@ ENDSCRIPT
         --replace-warn "@@DAEMONPATH@@" "${daemonPath}"
       chmod +x $out/bin/wifiman-desktopd
 
-      # Wrap the desktop GUI binary
+      # Wrap the desktop GUI binary. gappsWrapperArgs (from wrapGAppsHook3)
+      # contribute XDG_DATA_DIRS, GSETTINGS_SCHEMA_DIR, GI_TYPELIB_PATH, and
+      # GIO_EXTRA_MODULES so the WebKitGTK view finds gschemas/typelibs/TLS
+      # on minimal sessions that don't already populate them globally.
       wrapProgram $out/bin/wifiman-desktop \
+        "''${gappsWrapperArgs[@]}" \
         --prefix PATH : ${
           lib.makeBinPath [
             desktop-file-utils
@@ -125,8 +135,7 @@ ENDSCRIPT
           lib.makeLibraryPath [
             libayatana-appindicator
           ]
-        } \
-        --set GIO_EXTRA_MODULES "${glib-networking}/lib/gio/modules"
+        }
 
       runHook postInstall
     '';
