From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] marwaita-manjaro: add update script
Date: Sun, 30 Jun 2024 01:51:01 +0000
Message-ID: <323507.patch.873029b427b5@nixpkgs.nixlore.dev>
In-Reply-To: <323507@nixpkgs.nixlore.dev>
References: <323507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323507/commits/873029b427b56dd7fcb6c76c2f5f2d487c8c6c0b
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marwaita-manjaro/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/marwaita-manjaro/package.nix b/pkgs/by-name/ma/marwaita-manjaro/package.nix
index e00fe5ff2254..c87e27b988c4 100644
--- a/pkgs/by-name/ma/marwaita-manjaro/package.nix
+++ b/pkgs/by-name/ma/marwaita-manjaro/package.nix
@@ -5,6 +5,7 @@
 , gtk-engine-murrine
 , gtk_engines
 , librsvg
+, gitUpdater
 }:
 
 stdenv.mkDerivation rec {
@@ -37,6 +38,8 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = gitUpdater { };
+
   meta = with lib; {
     description = "Manjaro Style (green version) of Marwaita GTK theme";
     homepage = "https://www.pling.com/p/1351213/";
