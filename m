From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-wallpaperengine: drop
Date: Thu, 22 Aug 2024 08:26:01 +0000
Message-ID: <336496.patch.f7416676e02c@nixpkgs.nixlore.dev>
In-Reply-To: <336496@nixpkgs.nixlore.dev>
References: <336496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336496/commits/f7416676e02ce77fb6e1c6835550fedd787d5cab
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1eb0abaed0d8a5180473f0a25f0ed9e74309c840)
---
 .../li/linux-wallpaperengine/package.nix      | 76 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 76 deletions(-)
 delete mode 100644 pkgs/by-name/li/linux-wallpaperengine/package.nix

diff --git a/pkgs/by-name/li/linux-wallpaperengine/package.nix b/pkgs/by-name/li/linux-wallpaperengine/package.nix
deleted file mode 100644
index 02838ccb83cc..000000000000
--- a/pkgs/by-name/li/linux-wallpaperengine/package.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, ffmpeg
-, freeglut
-, freeimage
-, glew
-, glfw
-, glm
-, libGL
-, libpulseaudio
-, libX11
-, libXau
-, libXdmcp
-, libXext
-, libXpm
-, libXrandr
-, libXxf86vm
-, lz4
-, mpv
-, pkg-config
-, SDL2
-, SDL2_mixer
-, zlib
-}:
-
-stdenv.mkDerivation {
-  pname = "linux-wallpaperengine";
-  version = "unstable-2023-09-23";
-
-  src = fetchFromGitHub {
-    owner = "Almamu";
-    repo = "linux-wallpaperengine";
-    # upstream lacks versioned releases
-    rev = "21c38d9fd1d3d89376c870cec5c5e5dc7086bc3c";
-    hash = "sha256-bZlMHlNKSydh9eGm5cFSEtv/RV9sA5ABs99uurblBZY=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    ffmpeg
-    freeglut
-    freeimage
-    glew
-    glfw
-    glm
-    libGL
-    libpulseaudio
-    libX11
-    libXau
-    libXdmcp
-    libXext
-    libXrandr
-    libXpm
-    libXxf86vm
-    mpv
-    lz4
-    SDL2
-    SDL2_mixer.all
-    zlib
-  ];
-
-  meta = {
-    description = "Wallpaper Engine backgrounds for Linux";
-    homepage = "https://github.com/Almamu/linux-wallpaperengine";
-    license = lib.licenses.gpl3Only;
-    mainProgram = "linux-wallpaperengine";
-    maintainers = with lib.maintainers; [ eclairevoyant ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 94c075565980..877526d8e4c1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -674,6 +674,7 @@ mapAliases ({
   libxkbcommon_7 = throw "libxkbcommon_7 has been removed because it is impacted by security issues and not used in nixpkgs, move to 'libxkbcommon'"; # Added 2023-01-03
   lightdm_gtk_greeter = lightdm-gtk-greeter; # Added 2022-08-01
   lightstep-tracer-cpp = throw "lightstep-tracer-cpp is deprecated since 2022-08-29; the upstream recommends migration to opentelemetry projects.";
+  linux_wallpaperengine = throw "linux_wallpaperengine was removed due to freeimage dependency"; # Added 2024-07-19
   lispPackages_new = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
   lispPackages = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
   lispPackagesFor = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
