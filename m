From: "lyranico" <lyranico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dropbox: 206.3.6386 -> 216.4.4420
Date: Sun, 02 Feb 2025 15:29:14 +0000
Message-ID: <378851.patch.7d3651be42d9@nixpkgs.nixlore.dev>
In-Reply-To: <378851@nixpkgs.nixlore.dev>
References: <378851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378851/commits/7d3651be42d907a8b37456f5e8a900a649836c07
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/dropbox/default.nix            | 93 +++++++++++++++----
 1 file changed, 73 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index b9c2129824eb..8dc67db04f80 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -1,18 +1,36 @@
-{ stdenv, lib, buildFHSEnv, writeScript, makeDesktopItem }:
+{
+  stdenv,
+  lib,
+  buildFHSEnv,
+  writeScript,
+  makeDesktopItem,
+}:
 
-let platforms = [ "i686-linux" "x86_64-linux" ]; in
+let
+  platforms = [
+    "i686-linux"
+    "x86_64-linux"
+  ];
+in
 
 assert lib.elem stdenv.hostPlatform.system platforms;
 
 # Dropbox client to bootstrap installation.
 # The client is self-updating, so the actual version may be newer.
 let
-  version = "206.3.6386";
-
-  arch = {
-    x86_64-linux = "x86_64";
-    i686-linux   = "x86";
-  }.${stdenv.hostPlatform.system};
+  version =
+    {
+      x86_64-linux = "216.4.4420";
+      i686-linux = "206.3.6386";
+    }
+    .${stdenv.hostPlatform.system};
+
+  arch =
+    {
+      x86_64-linux = "x86_64";
+      i686-linux = "x86";
+    }
+    .${stdenv.hostPlatform.system};
 
   installer = "https://clientupdates.dropboxstatic.com/dbx-releng/client/dropbox-lnx.${arch}-${version}.tar.gz";
 
@@ -22,7 +40,10 @@ let
     comment = "Sync your files across computers and to the web";
     desktopName = "Dropbox";
     genericName = "File Synchronizer";
-    categories = [ "Network" "FileTransfer" ];
+    categories = [
+      "Network"
+      "FileTransfer"
+    ];
     startupNotify = false;
     icon = "dropbox";
   };
@@ -42,12 +63,41 @@ buildFHSEnv {
   # Dropbox's internal limit-to-one-instance check also relies on the PID.
   unsharePid = false;
 
-  targetPkgs = pkgs: with pkgs; with xorg; [
-    libICE libSM libX11 libXcomposite libXdamage libXext libXfixes libXrender libXmu
-    libXxf86vm libGL libxcb xkeyboardconfig
-    curl dbus firefox-bin fontconfig freetype gcc glib gnutar libxml2 libxslt
-    procps zlib libgbm libxshmfence libpthreadstubs libappindicator
-  ];
+  targetPkgs =
+    pkgs:
+    with pkgs;
+    with xorg;
+    [
+      libICE
+      libSM
+      libX11
+      libXcomposite
+      libXdamage
+      libXext
+      libXfixes
+      libXrender
+      libXmu
+      libXxf86vm
+      libGL
+      libxcb
+      xkeyboardconfig
+      curl
+      dbus
+      firefox-bin
+      fontconfig
+      freetype
+      gcc
+      glib
+      gnutar
+      libxml2
+      libxslt
+      procps
+      zlib
+      libgbm
+      libxshmfence
+      libpthreadstubs
+      libappindicator
+    ];
 
   extraInstallCommands = ''
     mkdir -p "$out/share/applications"
@@ -85,12 +135,15 @@ buildFHSEnv {
     exec "$HOME/.dropbox-dist/dropboxd" "$@"
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Online stored folders (daemon version)";
-    homepage    = "https://www.dropbox.com/";
-    license     = licenses.unfree;
-    maintainers = with maintainers; [ ttuegel ];
-    platforms   = [ "i686-linux" "x86_64-linux" ];
+    homepage = "https://www.dropbox.com/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ ttuegel ];
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
     mainProgram = "dropbox";
   };
 }
