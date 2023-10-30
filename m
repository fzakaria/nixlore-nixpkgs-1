From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] colloid-gtk-theme: remove update script
Date: Mon, 30 Oct 2023 15:01:45 +0000
Message-ID: <264375.patch.5dc12b6ba378@nixpkgs.nixlore.dev>
In-Reply-To: <264375@nixpkgs.nixlore.dev>
References: <264375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264375/commits/5dc12b6ba378feb0b5f5088d8f6806d7d9b51e76
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gitUpdater does not work anymore because upstream have tag names with
dates using a dot or a dash separator, like 2023-10-28 and 2023.04.11
---
 pkgs/data/themes/colloid-gtk-theme/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/data/themes/colloid-gtk-theme/default.nix b/pkgs/data/themes/colloid-gtk-theme/default.nix
index 6b56064b8734..9559754d98f7 100644
--- a/pkgs/data/themes/colloid-gtk-theme/default.nix
+++ b/pkgs/data/themes/colloid-gtk-theme/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenvNoCC
 , fetchFromGitHub
-, gitUpdater
 , gnome-themes-extra
 , gtk-engine-murrine
 , jdupes
@@ -64,8 +63,6 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru.updateScript = gitUpdater { };
-
   meta = with lib; {
     description = "A modern and clean Gtk theme";
     homepage = "https://github.com/vinceliuice/Colloid-gtk-theme";
