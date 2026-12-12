From: "Mikhail Marasanov" <mihamar2005@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] hammer-editor: package.nix formatting
Date: Sat, 12 Dec 2026 13:37:56 +0000
Message-ID: <601352.patch.2d48589e4914@nixpkgs.nixlore.dev>
In-Reply-To: <601352@nixpkgs.nixlore.dev>
References: <601352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601352/commits/2d48589e4914cb29ba2abeca753cb83ca2fc434e
X-GitHub-Login: imizgun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212133756.onNEFIumQznAeOqFA7GYJ2xifTN9MOIAcFed8NRwmoY@z>

---
 pkgs/by-name/ha/hammer-editor/package.nix | 40 +++++++++++------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ha/hammer-editor/package.nix b/pkgs/by-name/ha/hammer-editor/package.nix
index 45bdc1d76276..c651ab27615e 100644
--- a/pkgs/by-name/ha/hammer-editor/package.nix
+++ b/pkgs/by-name/ha/hammer-editor/package.nix
@@ -73,30 +73,30 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   installPhase = ''
-    runHook preInstall
+     runHook preInstall
 
-    mkdir -p $out/lib/hammer
-    cp -r . $out/lib/hammer
+     mkdir -p $out/lib/hammer
+     cp -r . $out/lib/hammer
 
-    install -Dm644 lib/hammer.png \
-      $out/share/icons/hicolor/256x256/apps/studio.darkrock.hammer.png
+     install -Dm644 lib/hammer.png \
+       $out/share/icons/hicolor/256x256/apps/studio.darkrock.hammer.png
 
-   makeWrapper $out/lib/hammer/bin/hammer $out/bin/hammer \
-      --prefix LD_LIBRARY_PATH : ${
-        lib.makeLibraryPath [
-          cairo
-          dbus
-          gdk-pixbuf
-          glib
-          gtk3
-          libGL
-          libxkbcommon
-          pango
-          wayland
-        ]
-      }
+    makeWrapper $out/lib/hammer/bin/hammer $out/bin/hammer \
+       --prefix LD_LIBRARY_PATH : ${
+         lib.makeLibraryPath [
+           cairo
+           dbus
+           gdk-pixbuf
+           glib
+           gtk3
+           libGL
+           libxkbcommon
+           pango
+           wayland
+         ]
+       }
 
-    runHook postInstall
+     runHook postInstall
   '';
 
   desktopItems = [
