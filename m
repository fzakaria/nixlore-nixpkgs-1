From: =?utf-8?q?Iv=C3=A1n_Villagrasa_P=C3=A9rez?= <56278092+ivvil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add support for linux-wallpaperengine
Date: Tue, 24 Oct 2023 20:07:02 +0000
Message-ID: <263221.patch.0d3350b48ed9@nixpkgs.nixlore.dev>
In-Reply-To: <263221@nixpkgs.nixlore.dev>
References: <263221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263221/commits/0d3350b48ed9520ee64ebfab73ee52735b3ae544
X-GitHub-Login: ivvil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux-wallpaperengine/default.nix         | 62 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 2 files changed, 65 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/graphics/linux-wallpaperengine/default.nix

diff --git a/pkgs/applications/graphics/linux-wallpaperengine/default.nix b/pkgs/applications/graphics/linux-wallpaperengine/default.nix
new file mode 100644
index 000000000000..06ab546404dd
--- /dev/null
+++ b/pkgs/applications/graphics/linux-wallpaperengine/default.nix
@@ -0,0 +1,62 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, freeimage
+, libXrandr
+, libXi
+, libXinerama
+, libXcursor
+, libGL
+, glew
+, freeglut
+, lz4
+, ffmpeg
+, libXxf86vm
+, glm
+, glfw
+, mpv
+, libpulseaudio
+, zlib
+, SDL2
+}:
+
+stdenv.mkDerivation rec {
+  pname = "linux-wallpaperengine";
+  version = "unstable-2023-09-23";
+  
+  src = fetchFromGitHub {
+    owner = "Almamu";
+    repo = "linux-wallpaperengine";
+    rev = "21c38d9fd1d3d89376c870cec5c5e5dc7086bc3c";
+    hash = "sha256-bZlMHlNKSydh9eGm5cFSEtv/RV9sA5ABs99uurblBZY=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    libXrandr
+    freeimage
+    libXi
+    libGL
+    glew
+    freeglut
+    libXinerama
+    libXcursor
+    lz4
+    ffmpeg
+    libXxf86vm
+    glm
+    glfw
+    mpv
+    libpulseaudio
+    zlib
+    SDL2
+  ];
+
+  meta = {
+    description = "Wallpaper Engine backgrounds for Linux!";
+    license = "lib.licenses.gpl3Only";
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1063f9dc59b4..57e37d652e91 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -42091,5 +42091,7 @@ with pkgs;
     buildGoModule = buildGo119Module; # build fails with 1.20
   };
 
-  code-maat = callPackage ../development/tools/code-maat {};
+  code-maat = callPackage ../development/tools/code-maat { };
+
+  linux-wallpaperengine = callPackage ../applications/graphics/linux-wallpaperengine {};
 }
