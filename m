From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] firewalld: add runtime programs as build inputs
Date: Thu, 13 Mar 2025 06:08:07 +0000
Message-ID: <389437.patch.ea5760762988@nixpkgs.nixlore.dev>
In-Reply-To: <389437@nixpkgs.nixlore.dev>
References: <389437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389437/commits/ea57607629880fda5c879797aa8e86846392a2a0
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firewalld/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/firewalld/package.nix b/pkgs/by-name/fi/firewalld/package.nix
index c71515ccec25..328c4171efe1 100644
--- a/pkgs/by-name/fi/firewalld/package.nix
+++ b/pkgs/by-name/fi/firewalld/package.nix
@@ -4,19 +4,22 @@
   fetchFromGitHub,
   autoconf,
   automake,
-  bash,
   docbook_xml_dtd_42,
   docbook-xsl-nons,
   glib,
   gobject-introspection,
   gtk3,
   intltool,
+  ipset,
+  iptables,
+  kmod,
   libnotify,
   libxml2,
   libxslt,
   networkmanagerapplet,
   pkg-config,
   python3,
+  sysctl,
   wrapGAppsNoGuiHook,
   withGui ? false,
 }:
@@ -74,11 +77,15 @@ stdenv.mkDerivation rec {
       docbook-xsl-nons
       glib
       intltool
+      ipset
+      iptables
+      kmod
       libxml2
       libxslt
       pkg-config
       python3
       python3.pkgs.wrapPython
+      sysctl
     ]
     ++ lib.optionals withGui [
       gobject-introspection
@@ -87,8 +94,11 @@ stdenv.mkDerivation rec {
 
   buildInputs =
     [
-      bash
       glib
+      ipset
+      iptables
+      kmod
+      sysctl
     ]
     ++ lib.optionals withGui [
       gtk3
