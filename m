From: "Martino Fontana" <tinozzo123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vvvvvv: move to pkgs/by-name
Date: Fri, 29 Mar 2024 21:46:05 +0000
Message-ID: <300093.patch.14405dccb71b@nixpkgs.nixlore.dev>
In-Reply-To: <300093@nixpkgs.nixlore.dev>
References: <300093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300093/commits/14405dccb71bc834569ae79df568b00d95a06104
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vv/vvvvvv/package.nix | 98 ++++++++++++++++++++++++++++++
 pkgs/games/vvvvvv/default.nix      | 98 ------------------------------
 pkgs/top-level/all-packages.nix    |  2 +-
 3 files changed, 99 insertions(+), 99 deletions(-)
 create mode 100644 pkgs/by-name/vv/vvvvvv/package.nix
 delete mode 100644 pkgs/games/vvvvvv/default.nix

diff --git a/pkgs/by-name/vv/vvvvvv/package.nix b/pkgs/by-name/vv/vvvvvv/package.nix
new file mode 100644
index 000000000000..a03f3617d2ff
--- /dev/null
+++ b/pkgs/by-name/vv/vvvvvv/package.nix
@@ -0,0 +1,98 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, fetchurl
+, cmake
+, makeWrapper
+, copyDesktopItems
+, makeDesktopItem
+, faudio
+, physfs
+, SDL2
+, tinyxml-2
+, Foundation
+, IOKit
+, makeAndPlay ? false
+}:
+
+stdenv.mkDerivation rec {
+  pname = "vvvvvv";
+  version = "2.4.1";
+
+  src = fetchFromGitHub {
+    owner = "TerryCavanagh";
+    repo = "VVVVVV";
+    rev = version;
+    sha256 = "sha256-HosrYBzx1Kh7rQIH7IAoOTPgpm4lgYOVR3MWtWX3usQ=";
+    fetchSubmodules = true;
+  };
+
+  dataZip = fetchurl {
+    url = "https://thelettervsixtim.es/makeandplay/data.zip";
+    name = "data.zip";
+    sha256 = "sha256-x2eAlZT2Ry2p9WE252ZX44ZA1YQWSkYRIlCsYpPswOo=";
+    meta.license = lib.licenses.unfree;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    faudio
+    physfs
+    SDL2
+    tinyxml-2
+  ] ++ lib.optionals stdenv.isDarwin [ Foundation IOKit ];
+
+  cmakeDir = "../desktop_version";
+
+  cmakeFlags = [
+    "-DBUNDLE_DEPENDENCIES=OFF"
+  ] ++ lib.optional makeAndPlay "-DMAKEANDPLAY=ON";
+
+  desktopItems = [
+    (makeDesktopItem {
+      type = "Application";
+      name = "VVVVVV";
+      desktopName = "VVVVVV";
+      comment = meta.description;
+      exec = pname;
+      icon = "VVVVVV";
+      terminal = false;
+      categories = [ "Game" ];
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 VVVVVV $out/bin/${pname}
+    install -Dm644 "$src/desktop_version/icon.ico" "$out/share/pixmaps/VVVVVV.png"
+    cp -r "$src/desktop_version/fonts/" "$out/share/"
+    cp -r "$src/desktop_version/lang/" "$out/share/"
+
+    wrapProgram $out/bin/${pname} \
+      --add-flags "-assets ${dataZip}" \
+      --add-flags "-langdir $out/share/lang" \
+      --add-flags "-fontsdir $out/share/fonts"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A retro-styled platform game" + lib.optionalString makeAndPlay " (redistributable, without original levels)";
+    longDescription = ''
+      VVVVVV is a platform game all about exploring one simple mechanical
+      idea - what if you reversed gravity instead of jumping?
+    '' + lib.optionalString makeAndPlay ''
+      (Redistributable version, doesn't include the original levels.)
+    '';
+    homepage = "https://thelettervsixtim.es";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ martfont ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/games/vvvvvv/default.nix b/pkgs/games/vvvvvv/default.nix
deleted file mode 100644
index a03f3617d2ff..000000000000
--- a/pkgs/games/vvvvvv/default.nix
+++ /dev/null
@@ -1,98 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, fetchurl
-, cmake
-, makeWrapper
-, copyDesktopItems
-, makeDesktopItem
-, faudio
-, physfs
-, SDL2
-, tinyxml-2
-, Foundation
-, IOKit
-, makeAndPlay ? false
-}:
-
-stdenv.mkDerivation rec {
-  pname = "vvvvvv";
-  version = "2.4.1";
-
-  src = fetchFromGitHub {
-    owner = "TerryCavanagh";
-    repo = "VVVVVV";
-    rev = version;
-    sha256 = "sha256-HosrYBzx1Kh7rQIH7IAoOTPgpm4lgYOVR3MWtWX3usQ=";
-    fetchSubmodules = true;
-  };
-
-  dataZip = fetchurl {
-    url = "https://thelettervsixtim.es/makeandplay/data.zip";
-    name = "data.zip";
-    sha256 = "sha256-x2eAlZT2Ry2p9WE252ZX44ZA1YQWSkYRIlCsYpPswOo=";
-    meta.license = lib.licenses.unfree;
-  };
-
-  nativeBuildInputs = [
-    cmake
-    makeWrapper
-    copyDesktopItems
-  ];
-
-  buildInputs = [
-    faudio
-    physfs
-    SDL2
-    tinyxml-2
-  ] ++ lib.optionals stdenv.isDarwin [ Foundation IOKit ];
-
-  cmakeDir = "../desktop_version";
-
-  cmakeFlags = [
-    "-DBUNDLE_DEPENDENCIES=OFF"
-  ] ++ lib.optional makeAndPlay "-DMAKEANDPLAY=ON";
-
-  desktopItems = [
-    (makeDesktopItem {
-      type = "Application";
-      name = "VVVVVV";
-      desktopName = "VVVVVV";
-      comment = meta.description;
-      exec = pname;
-      icon = "VVVVVV";
-      terminal = false;
-      categories = [ "Game" ];
-    })
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 VVVVVV $out/bin/${pname}
-    install -Dm644 "$src/desktop_version/icon.ico" "$out/share/pixmaps/VVVVVV.png"
-    cp -r "$src/desktop_version/fonts/" "$out/share/"
-    cp -r "$src/desktop_version/lang/" "$out/share/"
-
-    wrapProgram $out/bin/${pname} \
-      --add-flags "-assets ${dataZip}" \
-      --add-flags "-langdir $out/share/lang" \
-      --add-flags "-fontsdir $out/share/fonts"
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "A retro-styled platform game" + lib.optionalString makeAndPlay " (redistributable, without original levels)";
-    longDescription = ''
-      VVVVVV is a platform game all about exploring one simple mechanical
-      idea - what if you reversed gravity instead of jumping?
-    '' + lib.optionalString makeAndPlay ''
-      (Redistributable version, doesn't include the original levels.)
-    '';
-    homepage = "https://thelettervsixtim.es";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ martfont ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4d8ae8d5366f..fcb18177234f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37864,7 +37864,7 @@ with pkgs;
 
   voxelands = callPackage ../games/voxelands { };
 
-  vvvvvv = callPackage ../games/vvvvvv {
+  vvvvvv = callPackage ../by-name/vv/vvvvvv/package.nix {
     inherit (darwin.apple_sdk.frameworks) Foundation IOKit;
   };
 
