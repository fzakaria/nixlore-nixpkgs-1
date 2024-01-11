From: "Yisrael Dov Lebow" <lebow@lebowtech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] update solarus-quest-editor to 1.6.5 and fix segfault
Date: Thu, 11 Jan 2024 09:04:27 +0000
Message-ID: <280220.patch.5f42dfadfdb1@nixpkgs.nixlore.dev>
In-Reply-To: <280220@nixpkgs.nixlore.dev>
References: <280220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280220/commits/5f42dfadfdb1ba65f4c595caefc8895e6b7bb0a7
X-GitHub-Login: yisraeldov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/solarus-quest-editor/default.nix    | 57 ++++++++++++++-----
 1 file changed, 44 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/tools/solarus-quest-editor/default.nix b/pkgs/development/tools/solarus-quest-editor/default.nix
index 3dc60021b757..0c26eac18da3 100644
--- a/pkgs/development/tools/solarus-quest-editor/default.nix
+++ b/pkgs/development/tools/solarus-quest-editor/default.nix
@@ -1,30 +1,61 @@
 { lib, mkDerivation, fetchFromGitLab, cmake, luajit
-, SDL2, SDL2_image, SDL2_ttf, physfs, fetchpatch
-, openal, libmodplug, libvorbis, solarus
-, qtbase, qttools, glm }:
+, SDL2, SDL2_image, SDL2_ttf, physfs
+, openal, libmodplug, libvorbis, libtiff, solarus, libxcb
+, qt5, glm , gdb, fetchpatch}:
 
 mkDerivation rec {
   pname = "solarus-quest-editor";
-  version = "1.6.4";
+  version = "1.6.5";
 
   src = fetchFromGitLab {
     owner = "solarus-games";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1qbc2j9kalk7xqk9j27s7wnm5zawiyjs47xqkqphw683idmzmjzn";
+    sha256 = "sha256-oOZ48JKz5s+97xZFy+FXi0KQOC0FBj61LjF25Uh7ct8=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://gitlab.com/solarus-games/solarus-quest-editor/-/commit/81d5c7f1602cf355684d70a5e3449fefccfc44b8.patch";
-      sha256 = "tVUxkkDp2PcOHGy4dGvUcYj9gF7k4LN21VuxohCw9NE=";
-    })
+  patches = [(fetchpatch {
+    url = "https://gitlab.com/solarus-games/solarus-quest-editor/-/commit/88bc50d260ab93c4e36d4a32ded333c5e7b2226b.patch";
+    sha256 = "sha256-rKPcWzBn7E+E7WgPgjlVQ5ipQPI2LIvoJKi7zE8YM20=";
+  })];
+
+  nativeBuildInputs = [ cmake qt5.qttools qt5.full];
+  cmakeFlags = [
+    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
+  ];
+
+  # preInstall = ''
+  #   cp -vr ../assets ./bin/assets
+  # '';
+
+  # Custom post-install phase
+  postInstall = ''
+    # Copy the assets directory to the bin directory in the output path
+    mkdir -p $out/bin
+    cp -rv ../assets $out/bin/assets
+    cp -rv ../assets $out/bin/assets/assets
+  '';
+
+  buildInputs = [
+    SDL2
+    SDL2_image
+    SDL2_ttf
+    glm
+    libmodplug
+    libvorbis
+    qt5.full
+    libxcb
+    libtiff
+    openal
+    physfs
+    qt5.qtbase
+    qt5.qttools
+    solarus
+    luajit
+    gdb
   ];
 
-  nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ luajit SDL2 SDL2_image SDL2_ttf physfs openal
-    libmodplug libvorbis solarus qtbase qttools glm ];
 
   meta = with lib; {
     description = "The editor for the Zelda-like ARPG game engine, Solarus";
