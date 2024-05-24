From: "ash" <ash@sorrel.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wip: unvendor ffmpeg
Date: Fri, 24 May 2024 22:41:27 +0000
Message-ID: <314416.patch.a525a6d5d3e1@nixpkgs.nixlore.dev>
In-Reply-To: <314416@nixpkgs.nixlore.dev>
References: <314416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314416/commits/a525a6d5d3e1f93933242a3e4e4bc1718d52a4c6
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qo/qobuz-downloader/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qo/qobuz-downloader/package.nix b/pkgs/by-name/qo/qobuz-downloader/package.nix
index b09adcb64570..06b53c15c255 100644
--- a/pkgs/by-name/qo/qobuz-downloader/package.nix
+++ b/pkgs/by-name/qo/qobuz-downloader/package.nix
@@ -3,6 +3,7 @@
 , autoPatchelfHook
 , cairo
 , dpkg
+, ffmpeg
 , gdk-pixbuf
 , glib
 , gtk3
@@ -13,7 +14,7 @@
 , xdg-user-dirs
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "qobuz-downloader";
   version = "1.0.32"; # see usr/share/qobuz_downloader/data/flutter_assets/version.json
 
@@ -31,6 +32,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     at-spi2-atk
     cairo
+    ffmpeg
     gdk-pixbuf
     glib
     gtk3
@@ -40,9 +42,12 @@ stdenv.mkDerivation rec {
   unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc source";
 
   postPatch = ''
-    sed -i s@Exec=qobuz_downloader@Exec=$out/bin/qobuz_downloader@ usr/share/applications/qobuz_downloader.desktop
+    # reduce closure size
     rm usr/share/qobuz_downloader/data/flutter_assets/assets/tools/{ffmpeg.exe,id3-tag-cli,id3-tag-cli.exe}
-    # TODO: unvendor ffmpeg/id3-tags-cli
+    # unvendor ffmpeg
+    rm usr/share/qobuz_downloader/data/flutter_assets/assets/tools/ffmpeg
+    ln -s ${ffmpeg}/bin/ffmpeg usr/share/qobuz_downloader/data/flutter_assets/assets/tools/ffmpeg
+    # TODO: unvendor id3-tag-cli
   '';
 
   installPhase = ''
