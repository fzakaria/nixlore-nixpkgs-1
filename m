From: "Locochoco" <ivanrwpf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pangolin_0_6: init at 0.6
Date: Mon, 04 Mar 2024 22:20:34 +0000
Message-ID: <293337.patch.9d056bd1ca89@nixpkgs.nixlore.dev>
In-Reply-To: <293337@nixpkgs.nixlore.dev>
References: <293337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293337/commits/9d056bd1ca89250d3f089904390aebdb6dbd7df8
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pangolin_0_6/cstdint.patch | 23 ++++++++
 pkgs/by-name/pa/pangolin_0_6/package.nix   | 64 ++++++++++++++++++++++
 2 files changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/pa/pangolin_0_6/cstdint.patch
 create mode 100644 pkgs/by-name/pa/pangolin_0_6/package.nix

diff --git a/pkgs/by-name/pa/pangolin_0_6/cstdint.patch b/pkgs/by-name/pa/pangolin_0_6/cstdint.patch
new file mode 100644
index 000000000000..98e3cb29bf39
--- /dev/null
+++ b/pkgs/by-name/pa/pangolin_0_6/cstdint.patch
@@ -0,0 +1,23 @@
+diff --git a/include/pangolin/log/packetstream_tags.h b/include/pangolin/log/packetstream_tags.h
+index 13216f3d..66a5bd61 100644
+--- a/include/pangolin/log/packetstream_tags.h
++++ b/include/pangolin/log/packetstream_tags.h
+@@ -1,6 +1,7 @@
+ #pragma once
+ 
+ #include <string>
++#include <cstdint>
+ 
+ namespace pangolin {
+ 
+diff --git a/src/image/image_io_jpg.cpp b/src/image/image_io_jpg.cpp
+index cfa110a1..9b1b98df 100644
+--- a/src/image/image_io_jpg.cpp
++++ b/src/image/image_io_jpg.cpp
+@@ -1,5 +1,6 @@
+ #include <algorithm>
+ #include <fstream>
++#include <cstdint>
+ 
+ 
+ #include <pangolin/platform.h>
diff --git a/pkgs/by-name/pa/pangolin_0_6/package.nix b/pkgs/by-name/pa/pangolin_0_6/package.nix
new file mode 100644
index 000000000000..8f00e3764155
--- /dev/null
+++ b/pkgs/by-name/pa/pangolin_0_6/package.nix
@@ -0,0 +1,64 @@
+{ stdenv, lib, fetchFromGitHub, cmake, pkg-config, doxygen, glew
+, xorg, ffmpeg_4, libjpeg, libpng, libtiff, eigen
+, Carbon ? null, Cocoa ? null
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pangolin";
+
+  version = "v0.6";
+
+  src = fetchFromGitHub {
+    owner = "stevenlovegrove";
+    repo = "Pangolin";
+    rev = finalAttrs.version;
+    hash = "sha256-SPJh/mKHSaMH8tBKnW8JAbmJOMmqRqil8oLRI7tUcik=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    doxygen
+  ];
+
+  buildInputs = [
+    glew
+    xorg.libX11
+    ffmpeg_4
+    libjpeg
+    libpng
+    libtiff
+    eigen
+  ]
+  ++ lib.optionals stdenv.isDarwin [ Carbon Cocoa ];
+
+  # The tests use cmake's findPackage to find the installed version of
+  # pangolin, which isn't what we want (or available).
+  doCheck = false;
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_TESTS" false)
+  ];
+
+  patches = [
+    ./cstdint.patch
+  ];
+
+  meta = {
+    description = "A lightweight portable rapid development library for managing OpenGL display / interaction and abstracting video input";
+    longDescription = ''
+      Pangolin is a lightweight portable rapid development library for managing
+      OpenGL display / interaction and abstracting video input. At its heart is
+      a simple OpenGl viewport manager which can help to modularise 3D
+      visualisation without adding to its complexity, and offers an advanced
+      but intuitive 3D navigation handler. Pangolin also provides a mechanism
+      for manipulating program variables through config files and ui
+      integration, and has a flexible real-time plotter for visualising
+      graphical data.
+    '';
+    homepage = "https://github.com/stevenlovegrove/Pangolin";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ expipiplus1 locochoco ];
+    platforms = lib.platforms.all;
+  };
+})
+
