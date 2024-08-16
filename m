From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] feedbackd: 0.2.0 -> 0.4.1
Date: Fri, 16 Aug 2024 16:11:25 +0000
Message-ID: <335149.patch.dbe200a55831@nixpkgs.nixlore.dev>
In-Reply-To: <335149@nixpkgs.nixlore.dev>
References: <335149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335149/commits/dbe200a55831e9a915883887d40e4bcbbcfa1560
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feedbackd/package.nix |  6 +++++-
 pkgs/by-name/fe/feedbackd/sources.nix | 13 ++++++++-----
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fe/feedbackd/package.nix b/pkgs/by-name/fe/feedbackd/package.nix
index 68ebe5876601..554626c8bee2 100644
--- a/pkgs/by-name/fe/feedbackd/package.nix
+++ b/pkgs/by-name/fe/feedbackd/package.nix
@@ -7,6 +7,7 @@
   fetchFromGitLab,
   gi-docgen,
   glib,
+  gmobile,
   gobject-introspection,
   gsound,
   gtk-doc,
@@ -17,6 +18,7 @@
   ninja,
   pkg-config,
   stdenv,
+  umockdev,
   vala,
   wrapGAppsHook3,
 }:
@@ -41,12 +43,14 @@ stdenv.mkDerivation {
     docbook-xsl-nons
     docutils # for rst2man
     gi-docgen
+    gmobile
     gobject-introspection
     gtk-doc
     libxslt
     meson
     ninja
     pkg-config
+    umockdev
     vala
     wrapGAppsHook3
   ];
@@ -71,7 +75,7 @@ stdenv.mkDerivation {
 
   postInstall = ''
     mkdir -p $out/lib/udev/rules.d
-    sed "s|/usr/libexec/|$out/libexec/|" < $src/debian/feedbackd.udev > $out/lib/udev/rules.d/90-feedbackd.rules
+    sed "s|/usr/libexec/|$out/libexec/|" < $src/data/90-feedbackd.rules > $out/lib/udev/rules.d/90-feedbackd.rules
     cp ${themes}/data/* $out/share/feedbackd/themes/
   '';
 
diff --git a/pkgs/by-name/fe/feedbackd/sources.nix b/pkgs/by-name/fe/feedbackd/sources.nix
index 5d7374259d73..f55b8b400bcd 100644
--- a/pkgs/by-name/fe/feedbackd/sources.nix
+++ b/pkgs/by-name/fe/feedbackd/sources.nix
@@ -5,14 +5,16 @@
     let
       self = {
         pname = "feedbackd-device-themes";
-        version = "0.1.0";
+        version = "0.4.0";
 
         src = fetchFromGitLab {
+          pname = "feedbackd-device-themes-source";
+          inherit (self) version;
           domain = "source.puri.sm";
           owner = "Librem5";
           repo = "feedbackd-device-themes";
           rev = "v${self.version}";
-          hash = "sha256-YK9fJ3awmhf1FAhdz95T/POivSO93jsNApm+u4OOZ80=";
+          hash = "sha256-kY/+DyRxKEUzq7ctl6Va14AKUCpWU7NRQhJOwhtkJp8=";
         };
       };
     in
@@ -22,15 +24,16 @@
     let
       self = {
         pname = "feedbackd";
-        version = "0.2.0";
+        version = "0.4.1";
 
         src = fetchFromGitLab {
+          pname = "feedbackd-source";
+          inherit (self) version;
           domain = "source.puri.sm";
           owner = "Librem5";
           repo = "feedbackd";
           rev = "v${self.version}";
-          fetchSubmodules = true;
-          hash = "sha256-l5rfMx3ElW25A5WVqzfKBp57ebaNC9msqV7mvnwv10s=";
+          hash = "sha256-ta14DYqkid8Cp8fx9ZMGOOJroCBszN9/VrTN6mrpTZg=";
         };
       };
     in
