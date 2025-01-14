From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-settings-daemon: fix cross compilation
Date: Tue, 14 Jan 2025 08:16:08 +0000
Message-ID: <373666.patch.417670631a1d@nixpkgs.nixlore.dev>
In-Reply-To: <373666@nixpkgs.nixlore.dev>
References: <373666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373666/commits/417670631a1d9135f933aeced1676363d2e40067
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-settings-daemon/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gn/gnome-settings-daemon/package.nix b/pkgs/by-name/gn/gnome-settings-daemon/package.nix
index ce5d5400bf34..e07a354c20ba 100644
--- a/pkgs/by-name/gn/gnome-settings-daemon/package.nix
+++ b/pkgs/by-name/gn/gnome-settings-daemon/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   substituteAll,
+  buildPackages,
   fetchurl,
   meson,
   ninja,
@@ -59,12 +60,18 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  depsBuildBuild = [
+    buildPackages.stdenv.cc
+    pkg-config
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
     perl
     gettext
+    glib
     libxml2
     libxslt
     docbook_xsl
