From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] hexchat: order by alphabet
Date: Mon, 08 Jul 2024 21:20:21 +0000
Message-ID: <325649.patch.9f06069d5d88@nixpkgs.nixlore.dev>
In-Reply-To: <325649@nixpkgs.nixlore.dev>
References: <325649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325649/commits/9f06069d5d884ae21cc86532d8a618175dcecb9b
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/irc/hexchat/default.nix        | 48 +++++++++----------
 1 file changed, 24 insertions(+), 24 deletions(-)

diff --git a/pkgs/applications/networking/irc/hexchat/default.nix b/pkgs/applications/networking/irc/hexchat/default.nix
index 841ee77e0224..67e8ed2b01b1 100644
--- a/pkgs/applications/networking/irc/hexchat/default.nix
+++ b/pkgs/applications/networking/irc/hexchat/default.nix
@@ -1,24 +1,24 @@
 {
-  lib,
-  stdenv,
+  dbus-glib,
+  desktop-file-utils,
+  enchant2,
   fetchFromGitHub,
-  pkg-config,
   gtk2,
-  lua,
-  perl,
-  python3Packages,
-  pciutils,
-  dbus-glib,
+  isocodes,
+  lib,
   libcanberra-gtk2,
-  libproxy,
-  enchant2,
   libnotify,
-  openssl,
-  isocodes,
-  desktop-file-utils,
+  libproxy,
+  lua,
+  makeWrapper,
   meson,
   ninja,
-  makeWrapper,
+  openssl,
+  pciutils,
+  perl,
+  pkg-config,
+  python3Packages,
+  stdenv,
 }:
 
 stdenv.mkDerivation rec {
@@ -33,26 +33,26 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
+    makeWrapper
     meson
     ninja
     pkg-config
-    makeWrapper
   ];
 
   buildInputs = [
-    gtk2
-    lua
-    perl
-    python3Packages.python
-    python3Packages.cffi
-    pciutils
     dbus-glib
+    desktop-file-utils
+    gtk2
+    isocodes
     libcanberra-gtk2
-    libproxy
     libnotify
+    libproxy
+    lua
     openssl
-    desktop-file-utils
-    isocodes
+    pciutils
+    perl
+    python3Packages.cffi
+    python3Packages.python
     python3Packages.setuptools
   ];
 
