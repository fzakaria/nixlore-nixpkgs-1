From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ekho: move to by-name
Date: Sun, 08 Sep 2024 07:41:56 +0000
Message-ID: <340454.patch.8c2bb53e5a20@nixpkgs.nixlore.dev>
In-Reply-To: <340454@nixpkgs.nixlore.dev>
References: <340454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340454/commits/8c2bb53e5a20e2c842f867e228a85b340c4d08b9
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/ekho/default.nix | 55 ------------------------
 pkgs/by-name/ek/ekho/package.nix         | 55 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  4 --
 3 files changed, 55 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/applications/audio/ekho/default.nix
 create mode 100644 pkgs/by-name/ek/ekho/package.nix

diff --git a/pkgs/applications/audio/ekho/default.nix b/pkgs/applications/audio/ekho/default.nix
deleted file mode 100644
index c0cde8aaf9a1..000000000000
--- a/pkgs/applications/audio/ekho/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, pkg-config
-, autoconf
-, automake
-, libtool
-, libsndfile
-, libpulseaudio
-, espeak-ng
-, sonic
-, utf8cpp
-, AudioUnit
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ekho";
-  version = "9.0";
-
-  src = fetchFromGitHub {
-    owner = "hgneng";
-    repo = "ekho";
-    rev = "v${version}";
-    hash = "sha256-VYN9tR3BJXd3UA0V5vqQJNItJe1e1knZ+S7tLeaeYYk=";
-  };
-
-  preConfigure = ''
-    ./autogen.sh
-  '';
-
-  CXXFLAGS = [
-    "-O0"
-    "-I${lib.getDev utf8cpp}/include/utf8cpp"
-  ];
-
-  nativeBuildInputs = [ pkg-config autoconf automake libtool ];
-
-  buildInputs = [ libsndfile libpulseaudio espeak-ng sonic utf8cpp ]
-    ++ lib.optionals stdenv.isDarwin [ AudioUnit ];
-
-  meta = with lib; {
-    description = "Chinese text-to-speech software";
-    homepage = "http://www.eguidedog.net/ekho.php";
-    longDescription = ''
-      Ekho (余音) is a free, open source and multilingual text-to-speech (TTS)
-      software. It supports Cantonese (Chinese dialect spoken in Hong Kong and
-      part of Guangdong province), Mandarin (standard Chinese), Zhaoan Hakka
-      (a dialect in Taiwan), Tibetan, Ngangien (an ancient Chinese before
-      Yuan Dynasty) and Korean (in trial).
-    '';
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ aaronjheng ];
-  };
-}
diff --git a/pkgs/by-name/ek/ekho/package.nix b/pkgs/by-name/ek/ekho/package.nix
new file mode 100644
index 000000000000..0f691f457d46
--- /dev/null
+++ b/pkgs/by-name/ek/ekho/package.nix
@@ -0,0 +1,55 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, pkg-config
+, autoconf
+, automake
+, libtool
+, libsndfile
+, libpulseaudio
+, espeak-ng
+, sonic
+, utf8cpp
+, darwin
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ekho";
+  version = "9.0";
+
+  src = fetchFromGitHub {
+    owner = "hgneng";
+    repo = "ekho";
+    rev = "v${version}";
+    hash = "sha256-VYN9tR3BJXd3UA0V5vqQJNItJe1e1knZ+S7tLeaeYYk=";
+  };
+
+  preConfigure = ''
+    ./autogen.sh
+  '';
+
+  CXXFLAGS = [
+    "-O0"
+    "-I${lib.getDev utf8cpp}/include/utf8cpp"
+  ];
+
+  nativeBuildInputs = [ pkg-config autoconf automake libtool ];
+
+  buildInputs = [ libsndfile libpulseaudio espeak-ng sonic utf8cpp ]
+    ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.AudioUnit ];
+
+  meta = with lib; {
+    description = "Chinese text-to-speech software";
+    homepage = "http://www.eguidedog.net/ekho.php";
+    longDescription = ''
+      Ekho (余音) is a free, open source and multilingual text-to-speech (TTS)
+      software. It supports Cantonese (Chinese dialect spoken in Hong Kong and
+      part of Guangdong province), Mandarin (standard Chinese), Zhaoan Hakka
+      (a dialect in Taiwan), Tibetan, Ngangien (an ancient Chinese before
+      Yuan Dynasty) and Korean (in trial).
+    '';
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [ aaronjheng ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1415f7c7e3f3..fcdd2d13b0ba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29516,10 +29516,6 @@ with pkgs;
 
   oed = callPackage ../applications/editors/oed { };
 
-  ekho = callPackage ../applications/audio/ekho {
-    inherit (darwin.apple_sdk.frameworks) AudioUnit;
-  };
-
   electron-cash = libsForQt5.callPackage ../applications/misc/electron-cash { };
 
   electrum = libsForQt5.callPackage ../applications/misc/electrum { };
