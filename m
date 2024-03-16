From: "Kopatz" <7265381+Kropatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tetrio-desktop: 8.0.0 -> 9.0.0
Date: Sat, 16 Mar 2024 15:46:33 +0000
Message-ID: <296454.patch.9c141d5fb9b2@nixpkgs.nixlore.dev>
In-Reply-To: <296454@nixpkgs.nixlore.dev>
References: <296454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296454/commits/9c141d5fb9b2df45a25bd6b9aead99a78f98f322
X-GitHub-Login: Kropatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/tetrio-desktop/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/games/tetrio-desktop/default.nix b/pkgs/games/tetrio-desktop/default.nix
index e31491e94c90..97d73cddbb07 100644
--- a/pkgs/games/tetrio-desktop/default.nix
+++ b/pkgs/games/tetrio-desktop/default.nix
@@ -22,12 +22,12 @@
 
 stdenv.mkDerivation rec {
   pname = "tetrio-desktop";
-  version = "8.0.0";
+  version = "9.0.0";
 
   src = fetchurl {
-    url = "https://web.archive.org/web/20211228025517if_/https://tetr.io/about/desktop/builds/TETR.IO%20Setup.deb";
+    url = "https://web.archive.org/web/20240309215118if_/https://tetr.io/about/desktop/builds/9/TETR.IO%20Setup.deb";
     name = "tetrio-desktop.deb";
-    sha256 = "1nlblfhrph4cw8rpic9icrs78mzrxyskl7ggyy2i8bk9i07i21xf";
+    sha256 = "UriLwMB8D+/T32H4rPbkJAy/F/FFhNpd++0AR1lwEfs=";
   };
 
   nativeBuildInputs = [
@@ -64,10 +64,10 @@ stdenv.mkDerivation rec {
     cp -r opt/ usr/share/ $out
 
     mkdir $out/bin
-    ln -s $out/opt/TETR.IO/tetrio-desktop $out/bin/
+    ln -s $out/opt/TETR.IO/TETR.IO $out/bin/
 
-    substituteInPlace $out/share/applications/tetrio-desktop.desktop \
-      --replace "Exec=\"/opt/TETR.IO/tetrio-desktop\"" "Exec=\"$out/opt/TETR.IO/tetrio-desktop\""
+    substituteInPlace $out/share/applications/TETR.IO.desktop \
+      --replace-fail "Exec=/opt/TETR.IO/TETR.IO" "Exec=\"$out/opt/TETR.IO/TETR.IO\""
 
     runHook postInstall
   '';
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
   '';
 
   postFixup = ''
-    wrapProgram $out/opt/TETR.IO/tetrio-desktop \
+    wrapProgram $out/opt/TETR.IO/TETR.IO \
       --prefix LD_LIBRARY_PATH : ${libPath}:$out/opt/TETR.IO \
       ''${gappsWrapperArgs[@]}
   '';
@@ -93,5 +93,6 @@ stdenv.mkDerivation rec {
     platforms = [ "x86_64-linux" ];
     license = licenses.unfree;
     maintainers = with maintainers; [ wackbyte ];
+    mainProgram = "TETR.IO";
   };
 }
