From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sauerbraten: move to pkgs/by-name
Date: Wed, 11 Sep 2024 17:28:53 +0000
Message-ID: <341224.patch.664e6d6b18ef@nixpkgs.nixlore.dev>
In-Reply-To: <341224@nixpkgs.nixlore.dev>
References: <341224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341224/commits/664e6d6b18ef194fcdfb8807284d97c5983d4af7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sauerbraten/package.nix | 89 +++++++++++++++++++++++++
 pkgs/games/sauerbraten/default.nix      | 89 -------------------------
 pkgs/top-level/all-packages.nix         |  2 -
 3 files changed, 89 insertions(+), 91 deletions(-)
 create mode 100644 pkgs/by-name/sa/sauerbraten/package.nix
 delete mode 100644 pkgs/games/sauerbraten/default.nix

diff --git a/pkgs/by-name/sa/sauerbraten/package.nix b/pkgs/by-name/sa/sauerbraten/package.nix
new file mode 100644
index 000000000000..f23b1a296846
--- /dev/null
+++ b/pkgs/by-name/sa/sauerbraten/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  SDL2,
+  SDL2_image,
+  SDL2_mixer,
+  zlib,
+  makeWrapper,
+  copyDesktopItems,
+  makeDesktopItem,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "sauerbraten";
+  version = "2020-12-27";
+
+  src = fetchzip {
+    url = "mirror://sourceforge/sauerbraten/sauerbraten_${
+      builtins.replaceStrings [ "-" ] [ "_" ] version
+    }_linux.tar.bz2";
+    sha256 = "0llknzj23vx6f3y452by9c7wlhzclyq4bqi22qd52m3l916z2mn5";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    SDL2
+    SDL2_mixer
+    SDL2_image
+    zlib
+  ];
+
+  sourceRoot = "${src.name}/src";
+
+  enableParallelBuilding = true;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "sauerbraten";
+      exec = "sauerbraten_client %u";
+      icon = "sauerbraten";
+      desktopName = "Sauerbraten";
+      comment = "FPS that uses an improved version of the Cube engine";
+      categories = [
+        "Application"
+        "Game"
+        "ActionGame"
+      ];
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/icon/ $out/share/sauerbraten $out/share/doc/sauerbraten
+    cp -r "../docs/"* $out/share/doc/sauerbraten/
+    cp sauer_client sauer_server $out/share/sauerbraten/
+    cp -r ../packages ../data $out/share/sauerbraten/
+    ln -s $out/share/sauerbraten/cube.png $out/share/icon/sauerbraten.png
+
+    makeWrapper $out/share/sauerbraten/sauer_server $out/bin/sauerbraten_server \
+      --chdir "$out/share/sauerbraten"
+    makeWrapper $out/share/sauerbraten/sauer_client $out/bin/sauerbraten_client \
+      --chdir "$out/share/sauerbraten" \
+      --add-flags "-q\''${HOME}/.config/sauerbraten"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Free multiplayer & singleplayer first person shooter, the successor of the Cube FPS";
+    homepage = "http://sauerbraten.org";
+    maintainers = with maintainers; [
+      raskin
+      ajs124
+    ];
+    mainProgram = "sauerbraten_client";
+    hydraPlatforms =
+      # raskin: tested amd64-linux;
+      # not setting platforms because it is 0.5+ GiB of game data
+      [ ];
+    license = "freeware"; # as an aggregate - data files have different licenses code is under zlib license
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/games/sauerbraten/default.nix b/pkgs/games/sauerbraten/default.nix
deleted file mode 100644
index f23b1a296846..000000000000
--- a/pkgs/games/sauerbraten/default.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  SDL2,
-  SDL2_image,
-  SDL2_mixer,
-  zlib,
-  makeWrapper,
-  copyDesktopItems,
-  makeDesktopItem,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "sauerbraten";
-  version = "2020-12-27";
-
-  src = fetchzip {
-    url = "mirror://sourceforge/sauerbraten/sauerbraten_${
-      builtins.replaceStrings [ "-" ] [ "_" ] version
-    }_linux.tar.bz2";
-    sha256 = "0llknzj23vx6f3y452by9c7wlhzclyq4bqi22qd52m3l916z2mn5";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    copyDesktopItems
-  ];
-
-  buildInputs = [
-    SDL2
-    SDL2_mixer
-    SDL2_image
-    zlib
-  ];
-
-  sourceRoot = "${src.name}/src";
-
-  enableParallelBuilding = true;
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "sauerbraten";
-      exec = "sauerbraten_client %u";
-      icon = "sauerbraten";
-      desktopName = "Sauerbraten";
-      comment = "FPS that uses an improved version of the Cube engine";
-      categories = [
-        "Application"
-        "Game"
-        "ActionGame"
-      ];
-    })
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin $out/share/icon/ $out/share/sauerbraten $out/share/doc/sauerbraten
-    cp -r "../docs/"* $out/share/doc/sauerbraten/
-    cp sauer_client sauer_server $out/share/sauerbraten/
-    cp -r ../packages ../data $out/share/sauerbraten/
-    ln -s $out/share/sauerbraten/cube.png $out/share/icon/sauerbraten.png
-
-    makeWrapper $out/share/sauerbraten/sauer_server $out/bin/sauerbraten_server \
-      --chdir "$out/share/sauerbraten"
-    makeWrapper $out/share/sauerbraten/sauer_client $out/bin/sauerbraten_client \
-      --chdir "$out/share/sauerbraten" \
-      --add-flags "-q\''${HOME}/.config/sauerbraten"
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Free multiplayer & singleplayer first person shooter, the successor of the Cube FPS";
-    homepage = "http://sauerbraten.org";
-    maintainers = with maintainers; [
-      raskin
-      ajs124
-    ];
-    mainProgram = "sauerbraten_client";
-    hydraPlatforms =
-      # raskin: tested amd64-linux;
-      # not setting platforms because it is 0.5+ GiB of game data
-      [ ];
-    license = "freeware"; # as an aggregate - data files have different licenses code is under zlib license
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 03be6c25f504..2571984d8779 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35989,8 +35989,6 @@ with pkgs;
     openjdk = openjdk8;
   };
 
-  sauerbraten = callPackage ../games/sauerbraten { };
-
   scid = callPackage ../games/scid { };
 
   scid-vs-pc = callPackage ../games/scid-vs-pc { };
