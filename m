From: "Ram Kromberg" <ramkromberg@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] taglib2: init @ 2.0.1
Date: Thu, 06 Jun 2024 21:17:38 +0000
Message-ID: <317834.patch.22e62c6ecf8c@nixpkgs.nixlore.dev>
In-Reply-To: <317834@nixpkgs.nixlore.dev>
References: <317834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317834/commits/22e62c6ecf8cf0a3ca3f42617d3e7b1a6983a3a4
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/taglib/2.x.nix | 49 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  1 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/libraries/taglib/2.x.nix

diff --git a/pkgs/development/libraries/taglib/2.x.nix b/pkgs/development/libraries/taglib/2.x.nix
new file mode 100644
index 000000000000..de3be22144ed
--- /dev/null
+++ b/pkgs/development/libraries/taglib/2.x.nix
@@ -0,0 +1,49 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, zlib
+, testers
+, utf8cpp
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "taglib";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "taglib";
+    repo = "taglib";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-zoZir1TtYtEEZBudlGRLYPFIFJl5oad4+l64lytJ+bc=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ zlib utf8cpp ];
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=ON"
+    # Workaround unconditional ${prefix} until upstream is fixed:
+    #   https://github.com/taglib/taglib/issues/1098
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+  ];
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  meta = with lib; {
+    homepage = "https://taglib.org/";
+    description = "A library for reading and editing audio file metadata";
+    mainProgram = "taglib-config";
+    longDescription = ''
+      TagLib is a library for reading and editing the meta-data of several
+      popular audio formats. Currently it supports both ID3v1 and ID3v2 for MP3
+      files, Ogg Vorbis comments and ID3 tags and Vorbis comments in FLAC, MPC,
+      Speex, WavPack, TrueAudio, WAV, AIFF, MP4 and ASF files.
+    '';
+    license = with licenses; [ lgpl3 mpl11 ];
+    maintainers = with maintainers; [ ttuegel ];
+    pkgConfigModules = [ "taglib" "taglib_c" ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 32774b726b66..0965adfce940 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24549,6 +24549,7 @@ with pkgs;
   ta-lib = callPackage ../development/libraries/ta-lib { };
 
   taglib = callPackage ../development/libraries/taglib { };
+  taglib2 = callPackage ../development/libraries/taglib/2.x.nix { };
 
   taglib_extras = callPackage ../development/libraries/taglib-extras { };
 
