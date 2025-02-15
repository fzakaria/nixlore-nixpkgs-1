From: "nayeko" <196556004+nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dropbox: 206.3.6386 -> 217.4.4417
Date: Sat, 15 Feb 2025 01:45:18 +0000
Message-ID: <382192.patch.028c0c4825d9@nixpkgs.nixlore.dev>
In-Reply-To: <382192@nixpkgs.nixlore.dev>
References: <382192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382192/commits/028c0c4825d91d31e00efd0949c88e6291d84ee4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/dropbox/default.nix            | 93 +++++++++++++++----
 1 file changed, 73 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index b9c2129824eb..e912604623cb 100644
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
+      x86_64-linux = "217.4.4417";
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
