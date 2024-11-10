From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lxqt: refactor to take wayland into account
Date: Sun, 10 Nov 2024 00:16:18 +0000
Message-ID: <354883.patch.cd7b08e2a3fb@nixpkgs.nixlore.dev>
In-Reply-To: <354883@nixpkgs.nixlore.dev>
References: <354883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354883/commits/cd7b08e2a3fba10ef2c9f89c9a248502d167d6f3
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxqt/default.nix | 27 ++++++++-------------------
 1 file changed, 8 insertions(+), 19 deletions(-)

diff --git a/pkgs/desktops/lxqt/default.nix b/pkgs/desktops/lxqt/default.nix
index dc280a51d4c6..ac2e5b677ab6 100644
--- a/pkgs/desktops/lxqt/default.nix
+++ b/pkgs/desktops/lxqt/default.nix
@@ -94,11 +94,10 @@ let
 
       preRequisitePackages = [
         kdePackages.kwindowsystem # provides some QT plugins needed by lxqt-panel
-        kdePackages.libkscreen # provides plugins for screen management software
-        pkgs.libfm
-        pkgs.libfm-extra
-        pkgs.menu-cache
-        pkgs.openbox # default window manager
+        ###!kdePackages.libkscreen # provides plugins for screen management software
+        pkgs.libfm # has bin/libfm-pref-apps and bin/lxshortcut
+        ###!pkgs.libfm-extra # has only include and lib
+        pkgs.menu-cache # has libexec/menu-cache
         kdePackages.qtsvg # provides QT plugins for svg icons
       ];
 
@@ -115,7 +114,7 @@ let
         lxqt-about
         lxqt-admin
         lxqt-config
-        lxqt-globalkeys
+        lxqt-globalkeys # x11 only
         lxqt-menu-data
         lxqt-notificationd
         lxqt-openssh-askpass
@@ -125,7 +124,7 @@ let
         lxqt-session
         lxqt-sudo
         lxqt-themes
-        lxqt-wayland-session
+        lxqt-wayland-session # wayland only
         pavucontrol-qt
 
         ### CORE 2
@@ -136,22 +135,12 @@ let
 
       optionalPackages = [
         ### LXQt project
-        qterminal
-        obconf-qt
         lximage-qt
         lxqt-archiver
-
-        ### QtDesktop project
         qps
-        screengrab
-
-        ### Default icon theme
-        kdePackages.breeze-icons
-
-        ### Screen saver
-        pkgs.xscreensaver
+        qterminal
+        screengrab # x11 only
       ];
-
     };
 in
 makeScope kdePackages.newScope packages
