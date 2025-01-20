From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] mate.mate-sensors-applet: fix cross build
Date: Mon, 20 Jan 2025 13:21:06 +0000
Message-ID: <375316.patch.8e6046bf111f@nixpkgs.nixlore.dev>
In-Reply-To: <375316@nixpkgs.nixlore.dev>
References: <375316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375316/commits/8e6046bf111f297a394c593057dc70f8a0e58677
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/mate/mate-sensors-applet/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/mate/mate-sensors-applet/default.nix b/pkgs/desktops/mate/mate-sensors-applet/default.nix
index e6de3cd6f006..59df7dbddd47 100644
--- a/pkgs/desktops/mate/mate-sensors-applet/default.nix
+++ b/pkgs/desktops/mate/mate-sensors-applet/default.nix
@@ -5,6 +5,7 @@
   pkg-config,
   gettext,
   itstool,
+  glib,
   gtk3,
   libxml2,
   libxslt,
@@ -28,13 +29,14 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     gettext
+    glib # glib-compile-schemas
     itstool
+    libxml2 # xmllint
+    libxslt # xsltproc
   ];
 
   buildInputs = [
     gtk3
-    libxml2
-    libxslt
     libatasmart
     libnotify
     lm_sensors
