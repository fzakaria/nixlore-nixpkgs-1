From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lxtask: add update script
Date: Sat, 24 Aug 2024 19:34:02 +0000
Message-ID: <337075.patch.d881cf7d62de@nixpkgs.nixlore.dev>
In-Reply-To: <337075@nixpkgs.nixlore.dev>
References: <337075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337075/commits/d881cf7d62ded69b494df997b522e4801dccee12
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxde/core/lxtask/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/lxde/core/lxtask/default.nix b/pkgs/desktops/lxde/core/lxtask/default.nix
index 555ecca7b030..004d1986fb05 100644
--- a/pkgs/desktops/lxde/core/lxtask/default.nix
+++ b/pkgs/desktops/lxde/core/lxtask/default.nix
@@ -6,6 +6,7 @@
 , intltool
 , libintl
 , pkg-config
+, gitUpdater
 }:
 
 stdenv.mkDerivation rec {
@@ -32,6 +33,8 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--enable-gtk3" ];
 
+  passthru.updateScript = gitUpdater { };
+
   meta = with lib; {
     homepage = "http://lxde.sourceforge.net/";
     description = "Lightweight and desktop independent task manager";
