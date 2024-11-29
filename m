From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mate.mate-system-monitor: fix cross compilation, format with nixfmt
Date: Fri, 29 Nov 2024 18:18:33 +0000
Message-ID: <360186.patch.bf50468b8f4a@nixpkgs.nixlore.dev>
In-Reply-To: <360186@nixpkgs.nixlore.dev>
References: <360186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360186/commits/bf50468b8f4a8f0ca29e47f95022d9923cc63ed8
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mate/mate-system-monitor/default.nix      | 34 +++++++++++--------
 1 file changed, 19 insertions(+), 15 deletions(-)

diff --git a/pkgs/desktops/mate/mate-system-monitor/default.nix b/pkgs/desktops/mate/mate-system-monitor/default.nix
index f6b38ddec47f..72c0070c7617 100644
--- a/pkgs/desktops/mate/mate-system-monitor/default.nix
+++ b/pkgs/desktops/mate/mate-system-monitor/default.nix
@@ -1,18 +1,19 @@
-{ lib
-, stdenv
-, fetchurl
-, pkg-config
-, gettext
-, itstool
-, gtkmm3
-, libxml2
-, libgtop
-, librsvg
-, polkit
-, systemd
-, wrapGAppsHook3
-, mate-desktop
-, mateUpdateScript
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gettext,
+  itstool,
+  gtkmm3,
+  libxml2,
+  libgtop,
+  librsvg,
+  polkit,
+  systemd,
+  wrapGAppsHook3,
+  mate-desktop,
+  mateUpdateScript,
 }:
 
 stdenv.mkDerivation rec {
@@ -24,10 +25,13 @@ stdenv.mkDerivation rec {
     sha256 = "QtZj1rkPtTYevBP2VHmD1vHirHXcKuTxysbqYymWWiU=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     pkg-config
     gettext
     itstool
+    libxml2 # xmllint
     wrapGAppsHook3
   ];
 
