From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] marble-marcher-ce: cleanup
Date: Tue, 11 Mar 2025 08:44:09 +0000
Message-ID: <388928.patch.88b2678476d2@nixpkgs.nixlore.dev>
In-Reply-To: <388928@nixpkgs.nixlore.dev>
References: <388928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388928/commits/88b2678476d2f234c7b8f2126a9e5196df006e1b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marble-marcher-ce/package.nix | 78 ++++++++++---------
 1 file changed, 43 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/ma/marble-marcher-ce/package.nix b/pkgs/by-name/ma/marble-marcher-ce/package.nix
index 4643ed48ed71..4532d6225b2e 100644
--- a/pkgs/by-name/ma/marble-marcher-ce/package.nix
+++ b/pkgs/by-name/ma/marble-marcher-ce/package.nix
@@ -1,79 +1,87 @@
 {
   lib,
   stdenv,
-  makeWrapper,
-  makeDesktopItem,
-  copyDesktopItems,
   fetchFromGitHub,
-  sfml,
+
+  # nativeBuildInputs
+  cmake,
+  copyDesktopItems,
+  makeWrapper,
+
+  # buildInputs
   anttweakbar,
-  glm,
   eigen,
   glew,
-  cmake,
+  glm,
+  sfml,
+
+  makeDesktopItem,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "marble-marcher-ce";
   version = "1.4.6";
 
   src = fetchFromGitHub {
     owner = "WAUthethird";
     repo = "Marble-Marcher-Community-Edition";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-xzmbC0CnhHaUJ9UHvLDLJsABD/TaJAl+SLVRQRbD9P8=";
   };
 
+  postPatch =
+    # the path /home/MMCE is always added to DESTDIR
+    # we change this to a more sensible path
+    # see https://github.com/WAUthethird/Marble-Marcher-Community-Edition/issues/23
+    ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail '/home/MMCE' '/share/MMCE'
+    '';
+
+  nativeBuildInputs = [
+    cmake
+    copyDesktopItems
+    makeWrapper
+  ];
+
   buildInputs = [
-    sfml
     anttweakbar
-    glm
     eigen
     glew
+    glm
+    sfml
   ];
-  nativeBuildInputs = [
-    cmake
-    makeWrapper
-    copyDesktopItems
-  ];
-  installFlags = [ "DESTDIR=$(out)" ];
 
-  prePatch = ''
-    # the path /home/MMCE is always added to DESTDIR
-    # we change this to a more sensible path
-    # see https://github.com/WAUthethird/Marble-Marcher-Community-Edition/issues/23
-    substituteInPlace CMakeLists.txt \
-      --replace '/home/MMCE' '/share/MMCE'
-  '';
+  installFlags = [ "DESTDIR=$(out)" ];
 
   postInstall = ''
     mkdir $out/bin
     mkdir -p $out/share/icons/
     # The executable has to be run from the same directory the assets are in
-    makeWrapper $out/share/MMCE/MarbleMarcher $out/bin/${pname} --chdir $out/share/MMCE
-    ln -s $out/share/MMCE/images/MarbleMarcher.png $out/share/icons/${pname}.png
+    makeWrapper $out/share/MMCE/MarbleMarcher $out/bin/marble-marcher-ce --chdir $out/share/MMCE
+    ln -s $out/share/MMCE/images/MarbleMarcher.png $out/share/icons/marble-marcher-ce.png
   '';
 
   desktopItems = [
     (makeDesktopItem {
-      name = pname;
-      exec = pname;
-      icon = pname;
-      desktopName = pname;
-      comment = meta.description;
+      name = "marble-marcher-ce";
+      exec = "marble-marcher-ce";
+      icon = "marble-marcher-ce";
+      desktopName = "marble-marcher-ce";
+      comment = finalAttrs.meta.description;
       categories = [ "Game" ];
     })
   ];
 
-  meta = with lib; {
+  meta = {
     description = "A community-developed version of the original Marble Marcher - a fractal physics game";
     mainProgram = "marble-marcher-ce";
     homepage = "https://michaelmoroz.itch.io/mmce";
-    license = with licenses; [
+    license = with lib.licenses; [
       gpl2Plus # Code
       cc-by-30 # Assets
       ofl # Fonts
     ];
-    maintainers = with maintainers; [ rampoina ];
-    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ rampoina ];
+    platforms = lib.platforms.linux;
   };
-}
+})
