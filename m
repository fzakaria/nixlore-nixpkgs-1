From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pwvucontrol: format
Date: Tue, 28 May 2024 23:37:59 +0000
Message-ID: <315461.patch.430bf10a57e2@nixpkgs.nixlore.dev>
In-Reply-To: <315461@nixpkgs.nixlore.dev>
References: <315461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315461/commits/430bf10a57e22e501ff66ded1481679b0cdcf96e
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pw/pwvucontrol/package.nix | 49 +++++++++++++------------
 1 file changed, 25 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/pw/pwvucontrol/package.nix b/pkgs/by-name/pw/pwvucontrol/package.nix
index cc826b387ed3..5bf1616c2aaf 100644
--- a/pkgs/by-name/pw/pwvucontrol/package.nix
+++ b/pkgs/by-name/pw/pwvucontrol/package.nix
@@ -1,23 +1,24 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchFromGitLab
-, cargo
-, desktop-file-utils
-, meson
-, ninja
-, pkg-config
-, rustPlatform
-, rustc
-, wrapGAppsHook4
-, cairo
-, gdk-pixbuf
-, glib
-, gtk4
-, libadwaita
-, pango
-, pipewire
-, wireplumber
+{
+  lib,
+  cairo,
+  cargo,
+  desktop-file-utils,
+  fetchFromGitHub,
+  fetchFromGitLab,
+  gdk-pixbuf,
+  glib,
+  gtk4,
+  libadwaita,
+  meson,
+  ninja,
+  pango,
+  pipewire,
+  pkg-config,
+  rustPlatform,
+  rustc,
+  stdenv,
+  wireplumber,
+  wrapGAppsHook4,
 }:
 
 let
@@ -73,12 +74,12 @@ stdenv.mkDerivation rec {
     wireplumber_0_4
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Pipewire Volume Control";
     homepage = "https://github.com/saivert/pwvucontrol";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ figsoda ];
+    license = lib.licenses.gpl3Plus;
     mainProgram = "pwvucontrol";
-    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ figsoda ];
+    platforms = lib.platforms.linux;
   };
 }
