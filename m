From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] smartgithg: remove with statements
Date: Fri, 16 Aug 2024 21:29:30 +0000
Message-ID: <335232.patch.e659af6d2e4a@nixpkgs.nixlore.dev>
In-Reply-To: <335232@nixpkgs.nixlore.dev>
References: <335232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335232/commits/e659af6d2e4ab529438701f2516654e8066516cc
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smartgithg/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sm/smartgithg/package.nix b/pkgs/by-name/sm/smartgithg/package.nix
index d3bb1ed1b67d..d636c9d9b1ed 100644
--- a/pkgs/by-name/sm/smartgithg/package.nix
+++ b/pkgs/by-name/sm/smartgithg/package.nix
@@ -26,10 +26,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ jre adwaita-icon-theme gtk3 ];
 
-  preFixup = with lib; ''
+  preFixup = ''
     gappsWrapperArgs+=( \
-      --prefix PATH : ${makeBinPath [ jre which ]} \
-      --prefix LD_LIBRARY_PATH : ${makeLibraryPath [
+      --prefix PATH : ${lib.makeBinPath [ jre which ]} \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
         gtk3
         glib
         libXtst
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  desktopItem = with lib; makeDesktopItem rec {
+  desktopItem = makeDesktopItem rec {
     name = "smartgit";
     exec = "smartgit";
     comment = meta.description;
