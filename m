From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openrw: move to by-name
Date: Wed, 12 Mar 2025 22:46:31 +0000
Message-ID: <389379.patch.0d3c33b000d8@nixpkgs.nixlore.dev>
In-Reply-To: <389379@nixpkgs.nixlore.dev>
References: <389379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389379/commits/0d3c33b000d82bc936cc64eda7e9a5476d98edea
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrw/fix-ffmpeg-6.patch | 22 +++++++
 pkgs/by-name/op/openrw/package.nix        | 72 +++++++++++++++++++++
 pkgs/games/openrw/default.nix             | 79 -----------------------
 pkgs/games/openrw/fix-ffmpeg-6.patch      | 22 -------
 pkgs/top-level/all-packages.nix           |  4 --
 5 files changed, 94 insertions(+), 105 deletions(-)
 create mode 100644 pkgs/by-name/op/openrw/fix-ffmpeg-6.patch
 create mode 100644 pkgs/by-name/op/openrw/package.nix
 delete mode 100644 pkgs/games/openrw/default.nix
 delete mode 100644 pkgs/games/openrw/fix-ffmpeg-6.patch

diff --git a/pkgs/by-name/op/openrw/fix-ffmpeg-6.patch b/pkgs/by-name/op/openrw/fix-ffmpeg-6.patch
new file mode 100644
index 000000000000..a9d68a2bd294
--- /dev/null
+++ b/pkgs/by-name/op/openrw/fix-ffmpeg-6.patch
@@ -0,0 +1,22 @@
+From ad7be040894661b708f9c861696499640ac7f9dc Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Tomi=20L=C3=A4hteenm=C3=A4ki?= <lihis@lihis.net>
+Date: Fri, 1 Dec 2023 16:01:59 +0200
+Subject: [PATCH] SoundSource.cpp: return AVERROR_EOF when buffer is empty
+
+---
+ rwengine/src/audio/SoundSource.cpp | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/rwengine/src/audio/SoundSource.cpp b/rwengine/src/audio/SoundSource.cpp
+index c93376e73..d355cab74 100644
+--- a/rwengine/src/audio/SoundSource.cpp
++++ b/rwengine/src/audio/SoundSource.cpp
+@@ -55,7 +55,7 @@ int read_packet(void* opaque, uint8_t* buf, int buf_size) {
+     memcpy(buf, input->ptr, buf_size);
+     input->ptr += buf_size;
+     input->size -= buf_size;
+-    return buf_size;
++    return buf_size <= 0 ? AVERROR_EOF : buf_size;
+ }
+ }  // namespace
+ 
diff --git a/pkgs/by-name/op/openrw/package.nix b/pkgs/by-name/op/openrw/package.nix
new file mode 100644
index 000000000000..477f8d2cf342
--- /dev/null
+++ b/pkgs/by-name/op/openrw/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  sfml,
+  libGLU,
+  libGL,
+  bullet,
+  glm,
+  libmad,
+  openal,
+  SDL2,
+  boost,
+  ffmpeg_6,
+}:
+
+stdenv.mkDerivation {
+  version = "0-unstable-2024-04-20";
+  pname = "openrw";
+
+  src = fetchFromGitHub {
+    owner = "rwengine";
+    repo = "openrw";
+    rev = "f10a5a8f7abc79a0728847e9a10ee104a1216047";
+    hash = "sha256-4ydwPh/pCzuZNNOyZuEEeX4wzI+dqTtAxUyXOXz76zk=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    # SoundSource.cpp: return AVERROR_EOF when buffer is empty
+    # https://github.com/rwengine/openrw/pull/747
+    ./fix-ffmpeg-6.patch
+  ];
+
+  postPatch = lib.optional (stdenv.cc.isClang && (lib.versionAtLeast stdenv.cc.version "9")) ''
+    substituteInPlace cmake_configure.cmake \
+      --replace 'target_link_libraries(rw_interface INTERFACE "stdc++fs")' ""
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    sfml
+    libGLU
+    libGL
+    bullet
+    glm
+    libmad
+    openal
+    SDL2
+    boost
+    ffmpeg_6
+  ];
+
+  meta = with lib; {
+    description = "Unofficial open source recreation of the classic Grand Theft Auto III game executable";
+    homepage = "https://github.com/rwengine/openrw";
+    license = licenses.gpl3;
+    longDescription = ''
+      OpenRW is an open source re-implementation of Rockstar Games' Grand Theft
+      Auto III, a classic 3D action game first published in 2001.
+    '';
+    maintainers = with maintainers; [ kragniz ];
+    platforms = platforms.all;
+    mainProgram = "rwgame";
+  };
+}
diff --git a/pkgs/games/openrw/default.nix b/pkgs/games/openrw/default.nix
deleted file mode 100644
index fdec4d1fe770..000000000000
--- a/pkgs/games/openrw/default.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  ninja,
-  sfml,
-  libGLU,
-  libGL,
-  bullet,
-  glm,
-  libmad,
-  openal,
-  SDL2,
-  boost,
-  ffmpeg_6,
-  Cocoa,
-  OpenAL,
-}:
-
-stdenv.mkDerivation {
-  version = "0-unstable-2024-04-20";
-  pname = "openrw";
-
-  src = fetchFromGitHub {
-    owner = "rwengine";
-    repo = "openrw";
-    rev = "f10a5a8f7abc79a0728847e9a10ee104a1216047";
-    hash = "sha256-4ydwPh/pCzuZNNOyZuEEeX4wzI+dqTtAxUyXOXz76zk=";
-    fetchSubmodules = true;
-  };
-
-  patches = [
-    # SoundSource.cpp: return AVERROR_EOF when buffer is empty
-    # https://github.com/rwengine/openrw/pull/747
-    ./fix-ffmpeg-6.patch
-  ];
-
-  postPatch = lib.optional (stdenv.cc.isClang && (lib.versionAtLeast stdenv.cc.version "9")) ''
-    substituteInPlace cmake_configure.cmake \
-      --replace 'target_link_libraries(rw_interface INTERFACE "stdc++fs")' ""
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-  ];
-
-  buildInputs =
-    [
-      sfml
-      libGLU
-      libGL
-      bullet
-      glm
-      libmad
-      openal
-      SDL2
-      boost
-      ffmpeg_6
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      OpenAL
-      Cocoa
-    ];
-
-  meta = with lib; {
-    description = "Unofficial open source recreation of the classic Grand Theft Auto III game executable";
-    homepage = "https://github.com/rwengine/openrw";
-    license = licenses.gpl3;
-    longDescription = ''
-      OpenRW is an open source re-implementation of Rockstar Games' Grand Theft
-      Auto III, a classic 3D action game first published in 2001.
-    '';
-    maintainers = with maintainers; [ kragniz ];
-    platforms = platforms.all;
-    mainProgram = "rwgame";
-  };
-}
diff --git a/pkgs/games/openrw/fix-ffmpeg-6.patch b/pkgs/games/openrw/fix-ffmpeg-6.patch
deleted file mode 100644
index a9d68a2bd294..000000000000
--- a/pkgs/games/openrw/fix-ffmpeg-6.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-From ad7be040894661b708f9c861696499640ac7f9dc Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Tomi=20L=C3=A4hteenm=C3=A4ki?= <lihis@lihis.net>
-Date: Fri, 1 Dec 2023 16:01:59 +0200
-Subject: [PATCH] SoundSource.cpp: return AVERROR_EOF when buffer is empty
-
----
- rwengine/src/audio/SoundSource.cpp | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/rwengine/src/audio/SoundSource.cpp b/rwengine/src/audio/SoundSource.cpp
-index c93376e73..d355cab74 100644
---- a/rwengine/src/audio/SoundSource.cpp
-+++ b/rwengine/src/audio/SoundSource.cpp
-@@ -55,7 +55,7 @@ int read_packet(void* opaque, uint8_t* buf, int buf_size) {
-     memcpy(buf, input->ptr, buf_size);
-     input->ptr += buf_size;
-     input->size -= buf_size;
--    return buf_size;
-+    return buf_size <= 0 ? AVERROR_EOF : buf_size;
- }
- }  // namespace
- 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b5e2a2b94421..36d8e7ebf6c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16325,10 +16325,6 @@ with pkgs;
 
   openra = openraPackages.engines.release;
 
-  openrw = callPackage ../games/openrw {
-    inherit (darwin.apple_sdk.frameworks) Cocoa OpenAL;
-  };
-
   openspades = callPackage ../games/openspades {
     inherit (darwin.apple_sdk.frameworks) Cocoa;
   };
