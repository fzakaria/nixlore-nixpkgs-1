From: "annalee" <150648636+a-n-n-a-l-e-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] faustlive: unpin llvm, fix build, fix runtime
Date: Fri, 02 Feb 2024 10:56:55 +0000
Message-ID: <285776.patch.154e38dee610@nixpkgs.nixlore.dev>
In-Reply-To: <285776@nixpkgs.nixlore.dev>
References: <285776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285776/commits/154e38dee6103f263e2293fc4fa31c600558f9ed
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ebde9f932113ac20bb3526d644e4d3d04a96e9d6)
---
 pkgs/applications/audio/faust/faustlive.nix | 37 +++++++++++++--------
 1 file changed, 24 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/audio/faust/faustlive.nix b/pkgs/applications/audio/faust/faustlive.nix
index 375ecfbbea04..1d91f561c044 100644
--- a/pkgs/applications/audio/faust/faustlive.nix
+++ b/pkgs/applications/audio/faust/faustlive.nix
@@ -1,25 +1,25 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , cmake
 , pkg-config
 , which
 , alsa-lib
-, bc
-, coreutils
 , curl
 , faust
 , flac
 , gnutls
 , libjack2
 , libmicrohttpd
+, libmpg123
 , libogg
 , libopus
 , libsndfile
 , libtasn1
 , libvorbis
 , libxcb
-, llvm_10
+, llvm
 , p11-kit
 , qrencode
 , qt5
@@ -32,44 +32,55 @@ stdenv.mkDerivation rec {
     owner = "grame-cncm";
     repo = "faustlive";
     rev = version;
-    sha256 = "sha256-RqtdDkP63l/30sL5PDocvpar5TI4LdKfeeliSNeOHog=";
+    hash = "sha256-RqtdDkP63l/30sL5PDocvpar5TI4LdKfeeliSNeOHog=";
     fetchSubmodules = true;
   };
 
+  patches = [
+    # move mutex initialization outside assert call
+    # https://github.com/grame-cncm/faustlive/pull/59
+    (fetchpatch {
+      name = "initalize-mutexes.patch";
+      url = "https://github.com/grame-cncm/faustlive/commit/fdd46b12202def9731b9ed2f6363287af16be892.patch";
+      hash = "sha256-yH95Y4Jbqgs8siE9rtutmu5C2sNZwQMJzCgDYqNBDj4=";
+    })
+  ];
+
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
+    faust
+    llvm
     pkg-config
     qt5.wrapQtAppsHook
+    which
   ];
 
   buildInputs = [
     alsa-lib
-    bc
-    coreutils
     curl
     faust
     flac
     gnutls
     libjack2
     libmicrohttpd
+    libmpg123
     libogg
     libopus
     libsndfile
     libtasn1
     libvorbis
     libxcb
-    llvm_10
+    llvm
     p11-kit
     qrencode
     qt5.qtbase
-    which
   ];
 
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  postInstall = ''
-    wrapProgram $out/bin/FaustLive --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libmicrohttpd libsndfile faust llvm_10 ]}"
-  '';
+  cmakeFlags = [
+    "-DCMAKE_BUILD_WITH_INSTALL_RPATH=ON"
+  ];
 
   postPatch = "cd Build";
 
