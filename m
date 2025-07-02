From: "Benjamin Saunders" <ben.e.saunders@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.ffpyplayer: init at 4.5.3
Date: Wed, 02 Jul 2025 01:13:57 +0000
Message-ID: <421656.patch.0e9a2985d118@nixpkgs.nixlore.dev>
In-Reply-To: <421656@nixpkgs.nixlore.dev>
References: <421656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421656/commits/0e9a2985d11877a888a5a50e8736498688b85198
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ffpyplayer/default.nix     | 46 +++++++++++++++++++
 .../ffpyplayer/sws_scale_ptr.patch            | 13 ++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/ffpyplayer/default.nix
 create mode 100644 pkgs/development/python-modules/ffpyplayer/sws_scale_ptr.patch

diff --git a/pkgs/development/python-modules/ffpyplayer/default.nix b/pkgs/development/python-modules/ffpyplayer/default.nix
new file mode 100644
index 000000000000..7d6e47e0b1b8
--- /dev/null
+++ b/pkgs/development/python-modules/ffpyplayer/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  cython,
+  SDL2,
+  pkg-config,
+  ffmpeg_6,
+}:
+
+buildPythonPackage rec {
+  pname = "ffpyplayer";
+  version = "4.5.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-i5Yj4EmXunu/VHYxOqjZ6uJmXGX0A7Xe/0rFHxYVXn4=";
+  };
+
+  patches = [ ./sws_scale_ptr.patch ]; # https://github.com/matham/ffpyplayer/pull/182
+  patchFlags = [
+    "-p1"
+    "--binary"
+  ]; # CRLFs in pypi src dist
+
+  build-system = [
+    setuptools
+    cython
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  dependencies = [
+    SDL2
+    # https://github.com/matham/ffpyplayer/issues/166 blocks updating to 7
+    ffmpeg_6
+  ];
+
+  meta = {
+    description = "Python binding for the FFmpeg library for playing and writing media files";
+    homepage = "https://matham.github.io/ffpyplayer/index.html";
+    license = lib.licenses.lgpl3Only;
+  };
+}
diff --git a/pkgs/development/python-modules/ffpyplayer/sws_scale_ptr.patch b/pkgs/development/python-modules/ffpyplayer/sws_scale_ptr.patch
new file mode 100644
index 000000000000..40fffeee204d
--- /dev/null
+++ b/pkgs/development/python-modules/ffpyplayer/sws_scale_ptr.patch
@@ -0,0 +1,13 @@
+diff --git a/ffpyplayer/player/frame_queue.pyx b/ffpyplayer/player/frame_queue.pyx
+index 3c506ca..60ebedb 100644
+--- a/ffpyplayer/player/frame_queue.pyx
++++ b/ffpyplayer/player/frame_queue.pyx
+@@ -162,7 +162,7 @@ cdef class FrameQueue(object):
+             if player.img_convert_ctx == NULL:
+                 av_log(NULL, AV_LOG_FATAL, b"Cannot initialize the conversion context\n")
+                 raise_py_exception(b'Cannot initialize the conversion context.')
+-            sws_scale(player.img_convert_ctx, src_frame.data, src_frame.linesize,
++            sws_scale(player.img_convert_ctx, <const unsigned char* const*>src_frame.data, src_frame.linesize,
+                       0, vp.height, vp.frame.data, vp.frame.linesize)
+             av_frame_unref(src_frame)
+         return 0
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2efca39cea84..8a25f27640e1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5006,6 +5006,8 @@ self: super: with self; {
 
   ffmpy = callPackage ../development/python-modules/ffmpy { };
 
+  ffpyplayer = callPackage ../development/python-modules/ffpyplayer { };
+
   fhir-py = callPackage ../development/python-modules/fhir-py { };
 
   fiblary3-fork = callPackage ../development/python-modules/fiblary3-fork { };
