From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] treewide: avoid absolute paths in desktop file exec
Date: Mon, 05 Aug 2024 11:21:09 +0000
Message-ID: <332460.patch.8609650e35dc@nixpkgs.nixlore.dev>
In-Reply-To: <332460@nixpkgs.nixlore.dev>
References: <332460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332460/commits/8609650e35dc3c3fec078184f259a10245655b9d
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/phosh.nix          | 2 +-
 .../networking/instant-messengers/gomuks/default.nix           | 2 +-
 pkgs/applications/networking/ostinato/default.nix              | 2 +-
 .../networking/remote/vmware-horizon-client/default.nix        | 2 +-
 pkgs/applications/networking/ssb-patchwork/default.nix         | 2 +-
 pkgs/applications/networking/xpipe/default.nix                 | 2 +-
 pkgs/by-name/lo/localsend/package.nix                          | 3 +--
 pkgs/by-name/sv/svp/package.nix                                | 2 +-
 pkgs/games/ace-of-penguins/default.nix                         | 2 +-
 pkgs/games/scummvm/games.nix                                   | 2 +-
 pkgs/games/system-syzygy/default.nix                           | 2 +-
 pkgs/games/tome4/default.nix                                   | 2 +-
 pkgs/servers/pulseaudio/qpaeq.nix                              | 2 +-
 13 files changed, 13 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/phosh.nix b/nixos/modules/services/x11/desktop-managers/phosh.nix
index 12b39f927c01..066ada76e3c2 100644
--- a/nixos/modules/services/x11/desktop-managers/phosh.nix
+++ b/nixos/modules/services/x11/desktop-managers/phosh.nix
@@ -9,7 +9,7 @@ let
   oskItem = pkgs.makeDesktopItem {
     name = "sm.puri.OSK0";
     desktopName = "On-screen keyboard";
-    exec = "${pkgs.squeekboard}/bin/squeekboard";
+    exec = "squeekboard";
     categories = [ "GNOME" "Core" ];
     onlyShowIn = [ "GNOME" ];
     noDisplay = true;
diff --git a/pkgs/applications/networking/instant-messengers/gomuks/default.nix b/pkgs/applications/networking/instant-messengers/gomuks/default.nix
index 64b971b2353b..8b54390aa90a 100644
--- a/pkgs/applications/networking/instant-messengers/gomuks/default.nix
+++ b/pkgs/applications/networking/instant-messengers/gomuks/default.nix
@@ -32,7 +32,7 @@ buildGoModule rec {
     cp -r ${
       makeDesktopItem {
         name = "net.maunium.gomuks.desktop";
-        exec = "@out@/bin/gomuks";
+        exec = "gomuks";
         terminal = true;
         desktopName = "Gomuks";
         genericName = "Matrix client";
diff --git a/pkgs/applications/networking/ostinato/default.nix b/pkgs/applications/networking/ostinato/default.nix
index ef6702808781..85fa3537cdad 100644
--- a/pkgs/applications/networking/ostinato/default.nix
+++ b/pkgs/applications/networking/ostinato/default.nix
@@ -39,7 +39,7 @@ mkDerivation rec {
     comment       = "Network packet and traffic generator and analyzer with a friendly GUI";
     categories    = [ "Network" ];
     startupNotify = true;
-    exec          = "@out@/bin/ostinato";
+    exec          = "ostinato";
     icon          =  ostinatoIcon;
     extraConfig   = {
       "GenericName[it]" = "Generatore ed Analizzatore di pacchetti di rete";
diff --git a/pkgs/applications/networking/remote/vmware-horizon-client/default.nix b/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
index e223dfad5abe..9b5d4b78b9ee 100644
--- a/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
+++ b/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
@@ -118,7 +118,7 @@ let
     name = "vmware-view";
     desktopName = "VMware Horizon Client";
     icon = "${vmwareHorizonClientFiles}/share/icons/vmware-view.png";
-    exec = "${vmwareFHSUserEnv mainProgram}/bin/${mainProgram} %u";
+    exec = "${mainProgram} %u";
     mimeTypes = [ "x-scheme-handler/vmware-view" ];
   };
 
diff --git a/pkgs/applications/networking/ssb-patchwork/default.nix b/pkgs/applications/networking/ssb-patchwork/default.nix
index 4e271534a642..0f93679daf8d 100644
--- a/pkgs/applications/networking/ssb-patchwork/default.nix
+++ b/pkgs/applications/networking/ssb-patchwork/default.nix
@@ -21,7 +21,7 @@ let
 
   desktopItem = makeDesktopItem {
     name = "ssb-patchwork";
-    exec = "${binary}/bin/ssb-patchwork";
+    exec = "ssb-patchwork";
     icon = "ssb-patchwork";
     comment = "Client for the decentralized social network Secure Scuttlebutt";
     desktopName = "Patchwork";
diff --git a/pkgs/applications/networking/xpipe/default.nix b/pkgs/applications/networking/xpipe/default.nix
index 7a9bc8c6094e..3ff7c7e4cbf2 100644
--- a/pkgs/applications/networking/xpipe/default.nix
+++ b/pkgs/applications/networking/xpipe/default.nix
@@ -80,7 +80,7 @@ in stdenvNoCC.mkDerivation rec {
     categories = [ "Network" ];
     comment = "Your entire server infrastructure at your fingertips";
     desktopName = displayname;
-    exec = "/opt/${pname}/cli/bin/xpipe open %U";
+    exec = "xpipe open %U";
     genericName = "Shell connection hub";
     icon = "/opt/${pname}/logo.png";
     name = displayname;
diff --git a/pkgs/by-name/lo/localsend/package.nix b/pkgs/by-name/lo/localsend/package.nix
index d27d1b44fff1..03d4f243eb93 100644
--- a/pkgs/by-name/lo/localsend/package.nix
+++ b/pkgs/by-name/lo/localsend/package.nix
@@ -47,12 +47,11 @@ let
       done
       mkdir -p $out/share/applications
       cp $desktopItem/share/applications/*.desktop $out/share/applications
-      substituteInPlace $out/share/applications/*.desktop --subst-var out
     '';
 
     desktopItem = makeDesktopItem {
       name = "LocalSend";
-      exec = "@out@/bin/localsend_app";
+      exec = "localsend_app";
       icon = "localsend";
       desktopName = "LocalSend";
       startupWMClass = "localsend_app";
diff --git a/pkgs/by-name/sv/svp/package.nix b/pkgs/by-name/sv/svp/package.nix
index 30e540ba7416..08a169fef082 100644
--- a/pkgs/by-name/sv/svp/package.nix
+++ b/pkgs/by-name/sv/svp/package.nix
@@ -125,7 +125,7 @@ stdenv.mkDerivation {
   desktopItems = [
     (makeDesktopItem {
       name = "svp-manager4";
-      exec = "${fhs}/bin/SVPManager %f";
+      exec = "SVPManager %f";
       desktopName = "SVP 4 Linux";
       genericName = "Real time frame interpolation";
       icon = "svp-manager4";
diff --git a/pkgs/games/ace-of-penguins/default.nix b/pkgs/games/ace-of-penguins/default.nix
index fb15aedc1df8..28db7c83daed 100644
--- a/pkgs/games/ace-of-penguins/default.nix
+++ b/pkgs/games/ace-of-penguins/default.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   desktopItems = let
     generateItem = gameName: {
       name = "${pname}-${gameName}";
-      exec = "${placeholder "out"}/bin/${gameName}";
+      exec = gameName;
       comment = "Ace of Penguins ${gameName} Card Game";
       desktopName = gameName;
       genericName = gameName;
diff --git a/pkgs/games/scummvm/games.nix b/pkgs/games/scummvm/games.nix
index b146bf1bc49d..68c871dd0e1b 100644
--- a/pkgs/games/scummvm/games.nix
+++ b/pkgs/games/scummvm/games.nix
@@ -6,7 +6,7 @@ let
     categories  = [ "Game" "AdventureGame" ];
     comment     = description;
     desktopName = long;
-    exec        = "@out@/bin/${short}";
+    exec        = short;
     genericName = description;
     icon        = "scummvm";
     name        = name;
diff --git a/pkgs/games/system-syzygy/default.nix b/pkgs/games/system-syzygy/default.nix
index b478259a8a9c..7e68cc78d61a 100644
--- a/pkgs/games/system-syzygy/default.nix
+++ b/pkgs/games/system-syzygy/default.nix
@@ -3,7 +3,7 @@
 let
   desktopFile = makeDesktopItem {
     name = "system-syzygy";
-    exec = "@out@/bin/syzygy";
+    exec = "syzygy";
     comment = "A puzzle game";
     desktopName = "System Syzygy";
     categories = [ "Game" ];
diff --git a/pkgs/games/tome4/default.nix b/pkgs/games/tome4/default.nix
index ffb52b01e291..1e40bcec8cfc 100644
--- a/pkgs/games/tome4/default.nix
+++ b/pkgs/games/tome4/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   desktop = makeDesktopItem {
     desktopName = pname;
     name = pname;
-    exec = "@out@/bin/${pname}";
+    exec = pname;
     icon = pname;
     comment = "An open-source, single-player, role-playing roguelike game set in the world of Eyal.";
     type = "Application";
diff --git a/pkgs/servers/pulseaudio/qpaeq.nix b/pkgs/servers/pulseaudio/qpaeq.nix
index 8e899b024b49..d0b887ee193e 100644
--- a/pkgs/servers/pulseaudio/qpaeq.nix
+++ b/pkgs/servers/pulseaudio/qpaeq.nix
@@ -8,7 +8,7 @@
 let
   desktopItem = makeDesktopItem {
     name = "qpaeq";
-    exec = "@out@/bin/qpaeq";
+    exec = "qpaeq";
     icon = "audio-volume-high";
     desktopName = "qpaeq";
     genericName = "Audio equalizer";
