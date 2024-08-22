From: "Zane van Iperen" <zane@zanevaniperen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] vgmstream: move to by-name
Date: Thu, 22 Aug 2024 10:52:48 +0000
Message-ID: <336519.patch.46cfab58c2e6@nixpkgs.nixlore.dev>
In-Reply-To: <336519@nixpkgs.nixlore.dev>
References: <336519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336519/commits/46cfab58c2e6791e5251b4d07876fb3cd8dfedf4
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/vgmstream/default.nix | 54 -------------------
 pkgs/by-name/vg/vgmstream/package.nix         | 54 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 54 insertions(+), 56 deletions(-)
 delete mode 100644 pkgs/applications/audio/vgmstream/default.nix
 create mode 100644 pkgs/by-name/vg/vgmstream/package.nix

diff --git a/pkgs/applications/audio/vgmstream/default.nix b/pkgs/applications/audio/vgmstream/default.nix
deleted file mode 100644
index 349981a5fb64..000000000000
--- a/pkgs/applications/audio/vgmstream/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{ stdenv, lib, fetchFromGitHub, cmake, pkg-config, gtk3
-, audacious, mpg123, ffmpeg, libvorbis, libao, jansson, speex
-, nix-update-script
-, buildAudaciousPlugin ? false  # only build cli by default, pkgs.audacious-plugins sets this to enable plugin support
-}:
-
-stdenv.mkDerivation rec {
-  pname = "vgmstream";
-  version = "1951";
-
-  src = fetchFromGitHub {
-    owner = "vgmstream";
-    repo = "vgmstream";
-    rev = "refs/tags/r${version}";
-    sha256 = "sha256-Wa0FAUHdJtG+u9y3ZOt8dxRIo78lekFPghiu67KJZ9s=";
-  };
-
-  passthru.updateScript = nix-update-script {
-    attrPath = "vgmstream";
-    extraArgs = [ "--version-regex" "r(.*)" ];
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ] ++ lib.optional buildAudaciousPlugin gtk3;
-
-  buildInputs = [
-    mpg123
-    ffmpeg
-    libvorbis
-    libao
-    jansson
-    speex
-  ] ++ lib.optional buildAudaciousPlugin (audacious.override { audacious-plugins = null; });
-
-  preConfigure = ''
-    substituteInPlace cmake/dependencies/audacious.cmake \
-      --replace "pkg_get_variable(AUDACIOUS_PLUGIN_DIR audacious plugin_dir)" "set(AUDACIOUS_PLUGIN_DIR \"$out/lib/audacious\")"
-  '';
-
-  cmakeFlags = [
-    # It always tries to download it, no option to use the system one
-    "-DUSE_CELT=OFF"
-  ] ++ lib.optional (! buildAudaciousPlugin) "-DBUILD_AUDACIOUS=OFF";
-
-  meta = with lib; {
-    description = "Library for playback of various streamed audio formats used in video games";
-    homepage    = "https://vgmstream.org";
-    maintainers = with maintainers; [ zane ];
-    license     = with licenses; isc;
-    platforms   = with platforms; unix;
-  };
-}
diff --git a/pkgs/by-name/vg/vgmstream/package.nix b/pkgs/by-name/vg/vgmstream/package.nix
new file mode 100644
index 000000000000..349981a5fb64
--- /dev/null
+++ b/pkgs/by-name/vg/vgmstream/package.nix
@@ -0,0 +1,54 @@
+{ stdenv, lib, fetchFromGitHub, cmake, pkg-config, gtk3
+, audacious, mpg123, ffmpeg, libvorbis, libao, jansson, speex
+, nix-update-script
+, buildAudaciousPlugin ? false  # only build cli by default, pkgs.audacious-plugins sets this to enable plugin support
+}:
+
+stdenv.mkDerivation rec {
+  pname = "vgmstream";
+  version = "1951";
+
+  src = fetchFromGitHub {
+    owner = "vgmstream";
+    repo = "vgmstream";
+    rev = "refs/tags/r${version}";
+    sha256 = "sha256-Wa0FAUHdJtG+u9y3ZOt8dxRIo78lekFPghiu67KJZ9s=";
+  };
+
+  passthru.updateScript = nix-update-script {
+    attrPath = "vgmstream";
+    extraArgs = [ "--version-regex" "r(.*)" ];
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ] ++ lib.optional buildAudaciousPlugin gtk3;
+
+  buildInputs = [
+    mpg123
+    ffmpeg
+    libvorbis
+    libao
+    jansson
+    speex
+  ] ++ lib.optional buildAudaciousPlugin (audacious.override { audacious-plugins = null; });
+
+  preConfigure = ''
+    substituteInPlace cmake/dependencies/audacious.cmake \
+      --replace "pkg_get_variable(AUDACIOUS_PLUGIN_DIR audacious plugin_dir)" "set(AUDACIOUS_PLUGIN_DIR \"$out/lib/audacious\")"
+  '';
+
+  cmakeFlags = [
+    # It always tries to download it, no option to use the system one
+    "-DUSE_CELT=OFF"
+  ] ++ lib.optional (! buildAudaciousPlugin) "-DBUILD_AUDACIOUS=OFF";
+
+  meta = with lib; {
+    description = "Library for playback of various streamed audio formats used in video games";
+    homepage    = "https://vgmstream.org";
+    maintainers = with maintainers; [ zane ];
+    license     = with licenses; isc;
+    platforms   = with platforms; unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 19d719ec1825..7e2f58f17a82 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39169,8 +39169,6 @@ with pkgs;
 
   vhs = callPackage ../applications/misc/vhs { };
 
-  vgmstream = callPackage ../applications/audio/vgmstream { };
-
   viddy = callPackage ../tools/misc/viddy { };
 
   viennarna = callPackage ../applications/science/molecular-dynamics/viennarna { };
