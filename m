From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/93] gnome.gnome-nettool: Format with nixfmt
Date: Sun, 11 Aug 2024 14:13:46 +0000
Message-ID: <333917.patch.57662bfbd268@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/57662bfbd2685e0771f061280ff2dadf753bbd99
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/apps/gnome-nettool/default.nix      | 59 ++++++++++---------
 1 file changed, 31 insertions(+), 28 deletions(-)

diff --git a/pkgs/desktops/gnome/apps/gnome-nettool/default.nix b/pkgs/desktops/gnome/apps/gnome-nettool/default.nix
index 0ee7286e2314..54cb937c4bbf 100644
--- a/pkgs/desktops/gnome/apps/gnome-nettool/default.nix
+++ b/pkgs/desktops/gnome/apps/gnome-nettool/default.nix
@@ -1,22 +1,23 @@
-{ stdenv
-, lib
-, fetchurl
-, fetchpatch
-, desktop-file-utils
-, itstool
-, meson
-, ninja
-, pkg-config
-, python3
-, wrapGAppsHook3
-, glib
-, gtk3
-, libgtop
-, dnsutils
-, iputils
-, nmap
-, inetutils
-, gnome
+{
+  stdenv,
+  lib,
+  fetchurl,
+  fetchpatch,
+  desktop-file-utils,
+  itstool,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  wrapGAppsHook3,
+  glib,
+  gtk3,
+  libgtop,
+  dnsutils,
+  iputils,
+  nmap,
+  inetutils,
+  gnome,
 }:
 
 stdenv.mkDerivation rec {
@@ -24,7 +25,7 @@ stdenv.mkDerivation rec {
   version = "42.0";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.major version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/gnome-nettool/${lib.versions.major version}/gnome-nettool-${version}.tar.xz";
     sha256 = "pU8p7vIDiu5pVRyLGcpPdY5eueIJCkvGtWM9/wGIdR8=";
   };
 
@@ -60,19 +61,21 @@ stdenv.mkDerivation rec {
 
   preFixup = ''
     gappsWrapperArgs+=(
-      --prefix PATH : "${lib.makeBinPath [
-        dnsutils # for dig
-        iputils # for ping
-        nmap # for nmap
-        inetutils # for ping6, traceroute, whois
-      ]}"
+      --prefix PATH : "${
+        lib.makeBinPath [
+          dnsutils # for dig
+          iputils # for ping
+          nmap # for nmap
+          inetutils # for ping6, traceroute, whois
+        ]
+      }"
     )
   '';
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
-      attrPath = "gnome.${pname}";
+      packageName = "gnome-nettool";
+      attrPath = "gnome.gnome-nettool";
     };
   };
 
