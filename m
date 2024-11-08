From: "Nadia Holmquist Pedersen" <nadia@nhp.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] space-cadet-pinball: migrate to by-name
Date: Fri, 08 Nov 2024 18:17:12 +0000
Message-ID: <354555.patch.eadef8f4860c@nixpkgs.nixlore.dev>
In-Reply-To: <354555@nixpkgs.nixlore.dev>
References: <354555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354555/commits/eadef8f4860c9eff7d45a5f87031bc1c416d759a
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sp/space-cadet-pinball/package.nix        | 76 +++++++++++++++++++
 pkgs/games/space-cadet-pinball/default.nix    | 76 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 77 insertions(+), 77 deletions(-)
 create mode 100644 pkgs/by-name/sp/space-cadet-pinball/package.nix
 delete mode 100644 pkgs/games/space-cadet-pinball/default.nix

diff --git a/pkgs/by-name/sp/space-cadet-pinball/package.nix b/pkgs/by-name/sp/space-cadet-pinball/package.nix
new file mode 100644
index 000000000000..05102ed75ab2
--- /dev/null
+++ b/pkgs/by-name/sp/space-cadet-pinball/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchzip,
+  cmake,
+  SDL2,
+  SDL2_mixer,
+  Cocoa,
+  unrar-wrapper,
+  makeWrapper,
+}:
+
+let
+  assets =
+    (fetchzip {
+      url = "https://archive.org/download/SpaceCadet_Plus95/Space_Cadet.rar";
+      sha256 = "sha256-fC+zsR8BY6vXpUkVd6i1jF0IZZxVKVvNi6VWCKT+pA4=";
+      stripRoot = false;
+    }).overrideAttrs
+      (old: {
+        nativeBuildInputs = old.nativeBuildInputs ++ [ unrar-wrapper ];
+      });
+in
+stdenv.mkDerivation rec {
+  pname = "SpaceCadetPinball";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "k4zmu2a";
+    repo = pname;
+    rev = "Release_${version}";
+    hash = "sha256-W2P7Txv3RtmKhQ5c0+b4ghf+OMsN+ydUZt+6tB+LClM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+  ];
+  buildInputs = [
+    SDL2
+    SDL2_mixer
+  ] ++ lib.optional stdenv.hostPlatform.isDarwin Cocoa;
+
+  # Darwin needs a custom installphase since it is excluded from the cmake install
+  # https://github.com/k4zmu2a/SpaceCadetPinball/blob/0f88e43ba261bc21fa5c3ef9d44969a2a079d0de/CMakeLists.txt#L221
+  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    runHook preInstall
+    mkdir -p $out/bin
+    install ../bin/SpaceCadetPinball $out/bin
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    mkdir -p $out/lib/SpaceCadetPinball
+    install ${assets}/*.{DAT,DOC,MID,BMP,INF} ${assets}/Sounds/*.WAV $out/lib/SpaceCadetPinball
+
+    # Assets are loaded from the directory of the program is stored in
+    # https://github.com/k4zmu2a/SpaceCadetPinball/blob/de13d4e326b2dfa8e6dfb59815c0a8b9657f942d/SpaceCadetPinball/winmain.cpp#L119
+    mv $out/bin/SpaceCadetPinball $out/lib/SpaceCadetPinball
+    makeWrapper $out/lib/SpaceCadetPinball/SpaceCadetPinball $out/bin/SpaceCadetPinball
+  '';
+
+  meta = with lib; {
+    description = "Reverse engineering of 3D Pinball for Windows – Space Cadet, a game bundled with Windows";
+    homepage = "https://github.com/k4zmu2a/SpaceCadetPinball";
+    # The assets are unfree while the code is labeled as MIT
+    license = with licenses; [
+      unfree
+      mit
+    ];
+    maintainers = [ maintainers.hqurve ];
+    platforms = platforms.all;
+    mainProgram = "SpaceCadetPinball";
+  };
+}
diff --git a/pkgs/games/space-cadet-pinball/default.nix b/pkgs/games/space-cadet-pinball/default.nix
deleted file mode 100644
index 05102ed75ab2..000000000000
--- a/pkgs/games/space-cadet-pinball/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchzip,
-  cmake,
-  SDL2,
-  SDL2_mixer,
-  Cocoa,
-  unrar-wrapper,
-  makeWrapper,
-}:
-
-let
-  assets =
-    (fetchzip {
-      url = "https://archive.org/download/SpaceCadet_Plus95/Space_Cadet.rar";
-      sha256 = "sha256-fC+zsR8BY6vXpUkVd6i1jF0IZZxVKVvNi6VWCKT+pA4=";
-      stripRoot = false;
-    }).overrideAttrs
-      (old: {
-        nativeBuildInputs = old.nativeBuildInputs ++ [ unrar-wrapper ];
-      });
-in
-stdenv.mkDerivation rec {
-  pname = "SpaceCadetPinball";
-  version = "2.1.0";
-
-  src = fetchFromGitHub {
-    owner = "k4zmu2a";
-    repo = pname;
-    rev = "Release_${version}";
-    hash = "sha256-W2P7Txv3RtmKhQ5c0+b4ghf+OMsN+ydUZt+6tB+LClM=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    makeWrapper
-  ];
-  buildInputs = [
-    SDL2
-    SDL2_mixer
-  ] ++ lib.optional stdenv.hostPlatform.isDarwin Cocoa;
-
-  # Darwin needs a custom installphase since it is excluded from the cmake install
-  # https://github.com/k4zmu2a/SpaceCadetPinball/blob/0f88e43ba261bc21fa5c3ef9d44969a2a079d0de/CMakeLists.txt#L221
-  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    runHook preInstall
-    mkdir -p $out/bin
-    install ../bin/SpaceCadetPinball $out/bin
-    runHook postInstall
-  '';
-
-  postInstall = ''
-    mkdir -p $out/lib/SpaceCadetPinball
-    install ${assets}/*.{DAT,DOC,MID,BMP,INF} ${assets}/Sounds/*.WAV $out/lib/SpaceCadetPinball
-
-    # Assets are loaded from the directory of the program is stored in
-    # https://github.com/k4zmu2a/SpaceCadetPinball/blob/de13d4e326b2dfa8e6dfb59815c0a8b9657f942d/SpaceCadetPinball/winmain.cpp#L119
-    mv $out/bin/SpaceCadetPinball $out/lib/SpaceCadetPinball
-    makeWrapper $out/lib/SpaceCadetPinball/SpaceCadetPinball $out/bin/SpaceCadetPinball
-  '';
-
-  meta = with lib; {
-    description = "Reverse engineering of 3D Pinball for Windows – Space Cadet, a game bundled with Windows";
-    homepage = "https://github.com/k4zmu2a/SpaceCadetPinball";
-    # The assets are unfree while the code is labeled as MIT
-    license = with licenses; [
-      unfree
-      mit
-    ];
-    maintainers = [ maintainers.hqurve ];
-    platforms = platforms.all;
-    mainProgram = "SpaceCadetPinball";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 18481efe8262..867b7ad908b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17347,7 +17347,7 @@ with pkgs;
     buildShareware = true;
   };
 
-  space-cadet-pinball = callPackage ../games/space-cadet-pinball {
+  space-cadet-pinball = callPackage ../by-name/sp/space-cadet-pinball/package.nix {
     inherit (darwin.apple_sdk.frameworks) Cocoa;
   };
 
