From: "Claudio Bley" <claudio.bley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mediathekview: Remove mediathekview and MediathekView_ip4 wrappers
Date: Tue, 02 Jan 2024 21:44:53 +0000
Message-ID: <278357.patch.4ed99a51a77d@nixpkgs.nixlore.dev>
In-Reply-To: <278357@nixpkgs.nixlore.dev>
References: <278357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278357/commits/4ed99a51a77d21d57bd4ba07cf37d6d3288cff13
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2411.section.md |  2 ++
 pkgs/applications/video/mediathekview/default.nix | 12 ++----------
 2 files changed, 4 insertions(+), 10 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 7777df071b18..3a6557efa5b8 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -67,6 +67,8 @@
   services.portunus.ldap.package = pkgs.openldap.override { libxcrypt = pkgs.libxcrypt-legacy; };
   ```
 
+- The `mediathek` package no longer contains the `mediathekview` and `MediathekView_ipv4` programs.
+
 ## Other Notable Changes {#sec-release-24.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/applications/video/mediathekview/default.nix b/pkgs/applications/video/mediathekview/default.nix
index 4d9b0084a204..f9af9cca5bcc 100644
--- a/pkgs/applications/video/mediathekview/default.nix
+++ b/pkgs/applications/video/mediathekview/default.nix
@@ -35,24 +35,16 @@ stdenv.mkDerivation rec {
     install -m644 MediathekView.jar $out/lib
     install -m644 MediathekView.svg $out/share/pixmaps
 
-    makeWrapper ${jre}/bin/java $out/bin/mediathek \
-      --add-flags "${jvmArgs} -jar $out/lib/MediathekView.jar" \
-      --suffix LD_LIBRARY_PATH : "${libraryPath}"
-
     makeWrapper ${jre}/bin/java $out/bin/MediathekView \
       --add-flags "${jvmArgs} -jar $out/lib/MediathekView.jar" \
       --suffix LD_LIBRARY_PATH : "${libraryPath}"
 
-    makeWrapper ${jre}/bin/java $out/bin/MediathekView_ipv4 \
-      --add-flags "${jvmArgs} -Djava.net.preferIPv4Stack=true -jar $out/lib/MediathekView.jar" \
-      --suffix LD_LIBRARY_PATH : "${libraryPath}"
-
     runHook postInstall
   '';
 
   desktopItems = makeDesktopItem {
     name = "MediathekView";
-    exec = "mediathek";
+    exec = "MediathekView";
     icon = "MediathekView";
     desktopName = "MediathekView";
     comment = "Offers access to the Mediathek of different tv stations (ARD, ZDF, Arte, etc.)";
@@ -66,7 +58,7 @@ stdenv.mkDerivation rec {
     homepage = "https://mediathekview.de/";
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.gpl3Plus;
-    mainProgram = "mediathek";
+    mainProgram = "MediathekView";
     maintainers = with maintainers; [ moredread ];
     platforms = platforms.all;
   };
