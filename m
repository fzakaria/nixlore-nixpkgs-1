From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce.xfburn: 0.7.0 -> 0.7.1
Date: Mon, 15 Jul 2024 15:07:51 +0000
Message-ID: <327394.patch.f323e57a90ac@nixpkgs.nixlore.dev>
In-Reply-To: <327394@nixpkgs.nixlore.dev>
References: <327394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327394/commits/f323e57a90ac410d9952e755725c93e87de205db
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/xfburn/-/compare/xfburn-0.7.0...xfburn-0.7.1

Also enable optional udev and gstreamer support.
---
 .../xfce/applications/xfburn/default.nix      | 35 ++++++++++++++++---
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/xfburn/default.nix b/pkgs/desktops/xfce/applications/xfburn/default.nix
index d2ba14d27dff..af652b1ad225 100644
--- a/pkgs/desktops/xfce/applications/xfburn/default.nix
+++ b/pkgs/desktops/xfce/applications/xfburn/default.nix
@@ -1,15 +1,40 @@
-{ lib, mkXfceDerivation, docbook_xsl, exo, gtk3, libburn, libisofs, libxfce4ui, libxslt }:
+{
+  mkXfceDerivation,
+  lib,
+  docbook_xsl,
+  exo,
+  gst_all_1,
+  gtk3,
+  libburn,
+  libgudev,
+  libisofs,
+  libxfce4ui,
+  libxslt,
+}:
 
 mkXfceDerivation {
   category = "apps";
   pname = "xfburn";
-  version = "0.7.0";
+  version = "0.7.1";
   odd-unstable = false;
 
-  sha256 = "sha256-/CuV2tqja5fa2H2mmU9BP6tZHoCZZML5d2LL/CG3rno=";
+  sha256 = "sha256-wKJ9O4V1b2SoqC4dDKKLg7u8IK9TcjVEa4ZxQv3UOOI=";
 
-  nativeBuildInputs = [ libxslt docbook_xsl ];
-  buildInputs = [ exo gtk3 libburn libisofs libxfce4ui ];
+  nativeBuildInputs = [
+    libxslt
+    docbook_xsl
+  ];
+
+  buildInputs = [
+    exo
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gtk3
+    libburn
+    libgudev
+    libisofs
+    libxfce4ui
+  ];
 
   meta = with lib; {
     description = "Disc burner and project creator for Xfce";
