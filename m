From: "tilpner" <git@tilpner.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vivictpp: move to pkgs/by-name
Date: Wed, 25 Sep 2024 20:44:19 +0000
Message-ID: <344523.patch.90ba2b10c913@nixpkgs.nixlore.dev>
In-Reply-To: <344523@nixpkgs.nixlore.dev>
References: <344523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344523/commits/90ba2b10c91303f76391c92b2936260adb843a1c
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vivictpp/default.nix | 74 --------------------
 pkgs/by-name/vi/vivictpp/package.nix         | 74 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 74 insertions(+), 76 deletions(-)
 delete mode 100644 pkgs/applications/video/vivictpp/default.nix
 create mode 100644 pkgs/by-name/vi/vivictpp/package.nix

diff --git a/pkgs/applications/video/vivictpp/default.nix b/pkgs/applications/video/vivictpp/default.nix
deleted file mode 100644
index 114718177afe..000000000000
--- a/pkgs/applications/video/vivictpp/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{ lib, stdenv, fetchFromGitHub
-, meson, cmake, ninja, pkg-config
-, python3, git
-, SDL2, SDL2_ttf
-, freetype, harfbuzz
-, ffmpeg
-, cacert }:
-
-let
-  version = "1.0.0";
-  withSubprojects = stdenv.mkDerivation {
-    name = "sources-with-subprojects";
-
-    src = fetchFromGitHub {
-      owner = "vivictorg";
-      repo = "vivictpp";
-      rev = "v${version}";
-      hash = "sha256-dCtMjemEjXe63ELAfQhzJl3GecqWLcjL2y5Htn6hYgU=";
-    };
-
-    nativeBuildInputs = [
-      meson
-      cacert
-      git
-    ];
-
-    buildCommand = ''
-      cp -r --no-preserve=mode $src $out
-      cd $out
-
-      meson subprojects download
-      find subprojects -type d -name .git -prune -execdir rm -r {} +
-    '';
-
-    outputHashMode = "recursive";
-    outputHash = "sha256-a7NBQJt5T+KwP8Djc8TQiVLNZF8UcXlXrv2G/dZ54aM=";
-  };
-in stdenv.mkDerivation rec {
-  pname = "vivictpp";
-  inherit version;
-
-  src = withSubprojects;
-
-  nativeBuildInputs = [
-    meson
-    cmake
-    ninja
-    pkg-config
-
-    python3
-    git
-  ];
-
-  buildInputs = [
-    SDL2
-    SDL2_ttf
-    freetype
-    harfbuzz
-    ffmpeg
-  ];
-
-  preConfigure = ''
-    patchShebangs .
-  '';
-
-  meta = with lib; {
-    description = "Easy to use tool for subjective comparison of the visual quality of different encodings of the same video source";
-    homepage = "https://github.com/vivictorg/vivictpp";
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ tilpner ];
-    mainProgram = "vivictpp";
-  };
-}
diff --git a/pkgs/by-name/vi/vivictpp/package.nix b/pkgs/by-name/vi/vivictpp/package.nix
new file mode 100644
index 000000000000..114718177afe
--- /dev/null
+++ b/pkgs/by-name/vi/vivictpp/package.nix
@@ -0,0 +1,74 @@
+{ lib, stdenv, fetchFromGitHub
+, meson, cmake, ninja, pkg-config
+, python3, git
+, SDL2, SDL2_ttf
+, freetype, harfbuzz
+, ffmpeg
+, cacert }:
+
+let
+  version = "1.0.0";
+  withSubprojects = stdenv.mkDerivation {
+    name = "sources-with-subprojects";
+
+    src = fetchFromGitHub {
+      owner = "vivictorg";
+      repo = "vivictpp";
+      rev = "v${version}";
+      hash = "sha256-dCtMjemEjXe63ELAfQhzJl3GecqWLcjL2y5Htn6hYgU=";
+    };
+
+    nativeBuildInputs = [
+      meson
+      cacert
+      git
+    ];
+
+    buildCommand = ''
+      cp -r --no-preserve=mode $src $out
+      cd $out
+
+      meson subprojects download
+      find subprojects -type d -name .git -prune -execdir rm -r {} +
+    '';
+
+    outputHashMode = "recursive";
+    outputHash = "sha256-a7NBQJt5T+KwP8Djc8TQiVLNZF8UcXlXrv2G/dZ54aM=";
+  };
+in stdenv.mkDerivation rec {
+  pname = "vivictpp";
+  inherit version;
+
+  src = withSubprojects;
+
+  nativeBuildInputs = [
+    meson
+    cmake
+    ninja
+    pkg-config
+
+    python3
+    git
+  ];
+
+  buildInputs = [
+    SDL2
+    SDL2_ttf
+    freetype
+    harfbuzz
+    ffmpeg
+  ];
+
+  preConfigure = ''
+    patchShebangs .
+  '';
+
+  meta = with lib; {
+    description = "Easy to use tool for subjective comparison of the visual quality of different encodings of the same video source";
+    homepage = "https://github.com/vivictorg/vivictpp";
+    license = licenses.gpl2Plus;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ tilpner ];
+    mainProgram = "vivictpp";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bca02a560764..e545c5f7af08 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33669,8 +33669,6 @@ with pkgs;
       else null;
   };
 
-  vivictpp = callPackage ../applications/video/vivictpp { };
-
   primusLib = callPackage ../tools/X11/primus/lib.nix {
     nvidia_x11 = linuxPackages.nvidia_x11.override { libsOnly = true; };
   };
