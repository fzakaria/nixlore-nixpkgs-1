From: "devhell" <devhell@mailfresser.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] {lib}mediainfo{-gui}: move to by-name structure
Date: Thu, 04 Apr 2024 06:40:04 +0000
Message-ID: <301456.patch.81295a476a48@nixpkgs.nixlore.dev>
In-Reply-To: <301456@nixpkgs.nixlore.dev>
References: <301456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301456/commits/81295a476a484e20d810f3fa21c4758b9bfd84fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/mediainfo-gui/default.nix            | 37 ------------------
 pkgs/applications/misc/mediainfo/default.nix  | 33 ----------------
 pkgs/by-name/li/libmediainfo/package.nix      | 39 +++++++++++++++++++
 pkgs/by-name/me/mediainfo-gui/package.nix     | 37 ++++++++++++++++++
 pkgs/by-name/me/mediainfo/package.nix         | 33 ++++++++++++++++
 .../libraries/libmediainfo/default.nix        | 39 -------------------
 pkgs/top-level/all-packages.nix               |  6 ---
 7 files changed, 109 insertions(+), 115 deletions(-)
 delete mode 100644 pkgs/applications/misc/mediainfo-gui/default.nix
 delete mode 100644 pkgs/applications/misc/mediainfo/default.nix
 create mode 100644 pkgs/by-name/li/libmediainfo/package.nix
 create mode 100644 pkgs/by-name/me/mediainfo-gui/package.nix
 create mode 100644 pkgs/by-name/me/mediainfo/package.nix
 delete mode 100644 pkgs/development/libraries/libmediainfo/default.nix

diff --git a/pkgs/applications/misc/mediainfo-gui/default.nix b/pkgs/applications/misc/mediainfo-gui/default.nix
deleted file mode 100644
index bbb4f6432fb4..000000000000
--- a/pkgs/applications/misc/mediainfo-gui/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib, stdenv, fetchurl, autoreconfHook, pkg-config, libmediainfo, wxGTK32
-, desktop-file-utils, libSM, imagemagick, darwin }:
-
-let
-  inherit (darwin.apple_sdk.frameworks) Cocoa;
-in
-stdenv.mkDerivation rec {
-  pname = "mediainfo-gui";
-  version = "24.01.1";
-
-  src = fetchurl {
-    url = "https://mediaarea.net/download/source/mediainfo/${version}/mediainfo_${version}.tar.xz";
-    hash = "sha256-MupkbVyGxj1UQY0QsnNiYKtD5Lcn+B6N1ez16bXj/TQ=";
-  };
-
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
-
-  buildInputs = [ libmediainfo wxGTK32 desktop-file-utils libSM imagemagick ]
-    ++ lib.optionals stdenv.isDarwin [ Cocoa ];
-
-  sourceRoot = "MediaInfo/Project/GNU/GUI";
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    description = "Supplies technical and tag information about a video or audio file (GUI version)";
-    longDescription = ''
-      MediaInfo is a convenient unified display of the most relevant technical
-      and tag data for video and audio files.
-    '';
-    homepage = "https://mediaarea.net/";
-    license = licenses.bsd2;
-    platforms = platforms.unix;
-    maintainers = [ maintainers.devhell ];
-    mainProgram = "mediainfo-gui";
-  };
-}
diff --git a/pkgs/applications/misc/mediainfo/default.nix b/pkgs/applications/misc/mediainfo/default.nix
deleted file mode 100644
index 3891715e7b23..000000000000
--- a/pkgs/applications/misc/mediainfo/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib, stdenv, fetchurl, autoreconfHook, pkg-config, libzen, libmediainfo, zlib }:
-
-stdenv.mkDerivation rec {
-  pname = "mediainfo";
-  version = "24.01.1";
-
-  src = fetchurl {
-    url = "https://mediaarea.net/download/source/mediainfo/${version}/mediainfo_${version}.tar.xz";
-    hash = "sha256-MupkbVyGxj1UQY0QsnNiYKtD5Lcn+B6N1ez16bXj/TQ=";
-  };
-
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
-  buildInputs = [ libzen libmediainfo zlib ];
-
-  sourceRoot = "MediaInfo/Project/GNU/CLI";
-
-  configureFlags = [ "--with-libmediainfo=${libmediainfo}" ];
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    description = "Supplies technical and tag information about a video or audio file";
-    longDescription = ''
-      MediaInfo is a convenient unified display of the most relevant technical
-      and tag data for video and audio files.
-    '';
-    homepage = "https://mediaarea.net/";
-    license = licenses.bsd2;
-    platforms = platforms.unix;
-    maintainers = [ maintainers.devhell ];
-    mainProgram = "mediainfo";
-  };
-}
diff --git a/pkgs/by-name/li/libmediainfo/package.nix b/pkgs/by-name/li/libmediainfo/package.nix
new file mode 100644
index 000000000000..ee81e63ba5e4
--- /dev/null
+++ b/pkgs/by-name/li/libmediainfo/package.nix
@@ -0,0 +1,39 @@
+{ lib, stdenv, fetchurl, autoreconfHook, pkg-config, libzen, zlib }:
+
+stdenv.mkDerivation rec {
+  pname = "libmediainfo";
+  version = "24.01";
+
+  src = fetchurl {
+    url = "https://mediaarea.net/download/source/libmediainfo/${version}/libmediainfo_${version}.tar.xz";
+    hash = "sha256-oC38Zon0hc7Ab6EqNBTDw6ooU7Td4YrqtLVKVsgxYlk=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  buildInputs = [ zlib ];
+  propagatedBuildInputs = [ libzen ];
+
+  sourceRoot = "MediaInfoLib/Project/GNU/Library";
+
+  postPatch = lib.optionalString (stdenv.cc.targetPrefix != "") ''
+    substituteInPlace configure.ac \
+      --replace "pkg-config " "${stdenv.cc.targetPrefix}pkg-config "
+  '';
+
+  configureFlags = [ "--enable-shared" ];
+
+  enableParallelBuilding = true;
+
+  postInstall = ''
+    install -vD -m 644 libmediainfo.pc "$out/lib/pkgconfig/libmediainfo.pc"
+  '';
+
+  meta = with lib; {
+    description = "Shared library for mediainfo";
+    homepage = "https://mediaarea.net/";
+    changelog = "https://mediaarea.net/MediaInfo/ChangeLog";
+    license = licenses.bsd2;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.devhell ];
+  };
+}
diff --git a/pkgs/by-name/me/mediainfo-gui/package.nix b/pkgs/by-name/me/mediainfo-gui/package.nix
new file mode 100644
index 000000000000..bbb4f6432fb4
--- /dev/null
+++ b/pkgs/by-name/me/mediainfo-gui/package.nix
@@ -0,0 +1,37 @@
+{ lib, stdenv, fetchurl, autoreconfHook, pkg-config, libmediainfo, wxGTK32
+, desktop-file-utils, libSM, imagemagick, darwin }:
+
+let
+  inherit (darwin.apple_sdk.frameworks) Cocoa;
+in
+stdenv.mkDerivation rec {
+  pname = "mediainfo-gui";
+  version = "24.01.1";
+
+  src = fetchurl {
+    url = "https://mediaarea.net/download/source/mediainfo/${version}/mediainfo_${version}.tar.xz";
+    hash = "sha256-MupkbVyGxj1UQY0QsnNiYKtD5Lcn+B6N1ez16bXj/TQ=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
+
+  buildInputs = [ libmediainfo wxGTK32 desktop-file-utils libSM imagemagick ]
+    ++ lib.optionals stdenv.isDarwin [ Cocoa ];
+
+  sourceRoot = "MediaInfo/Project/GNU/GUI";
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Supplies technical and tag information about a video or audio file (GUI version)";
+    longDescription = ''
+      MediaInfo is a convenient unified display of the most relevant technical
+      and tag data for video and audio files.
+    '';
+    homepage = "https://mediaarea.net/";
+    license = licenses.bsd2;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.devhell ];
+    mainProgram = "mediainfo-gui";
+  };
+}
diff --git a/pkgs/by-name/me/mediainfo/package.nix b/pkgs/by-name/me/mediainfo/package.nix
new file mode 100644
index 000000000000..3891715e7b23
--- /dev/null
+++ b/pkgs/by-name/me/mediainfo/package.nix
@@ -0,0 +1,33 @@
+{ lib, stdenv, fetchurl, autoreconfHook, pkg-config, libzen, libmediainfo, zlib }:
+
+stdenv.mkDerivation rec {
+  pname = "mediainfo";
+  version = "24.01.1";
+
+  src = fetchurl {
+    url = "https://mediaarea.net/download/source/mediainfo/${version}/mediainfo_${version}.tar.xz";
+    hash = "sha256-MupkbVyGxj1UQY0QsnNiYKtD5Lcn+B6N1ez16bXj/TQ=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  buildInputs = [ libzen libmediainfo zlib ];
+
+  sourceRoot = "MediaInfo/Project/GNU/CLI";
+
+  configureFlags = [ "--with-libmediainfo=${libmediainfo}" ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Supplies technical and tag information about a video or audio file";
+    longDescription = ''
+      MediaInfo is a convenient unified display of the most relevant technical
+      and tag data for video and audio files.
+    '';
+    homepage = "https://mediaarea.net/";
+    license = licenses.bsd2;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.devhell ];
+    mainProgram = "mediainfo";
+  };
+}
diff --git a/pkgs/development/libraries/libmediainfo/default.nix b/pkgs/development/libraries/libmediainfo/default.nix
deleted file mode 100644
index ee81e63ba5e4..000000000000
--- a/pkgs/development/libraries/libmediainfo/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib, stdenv, fetchurl, autoreconfHook, pkg-config, libzen, zlib }:
-
-stdenv.mkDerivation rec {
-  pname = "libmediainfo";
-  version = "24.01";
-
-  src = fetchurl {
-    url = "https://mediaarea.net/download/source/libmediainfo/${version}/libmediainfo_${version}.tar.xz";
-    hash = "sha256-oC38Zon0hc7Ab6EqNBTDw6ooU7Td4YrqtLVKVsgxYlk=";
-  };
-
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
-  buildInputs = [ zlib ];
-  propagatedBuildInputs = [ libzen ];
-
-  sourceRoot = "MediaInfoLib/Project/GNU/Library";
-
-  postPatch = lib.optionalString (stdenv.cc.targetPrefix != "") ''
-    substituteInPlace configure.ac \
-      --replace "pkg-config " "${stdenv.cc.targetPrefix}pkg-config "
-  '';
-
-  configureFlags = [ "--enable-shared" ];
-
-  enableParallelBuilding = true;
-
-  postInstall = ''
-    install -vD -m 644 libmediainfo.pc "$out/lib/pkgconfig/libmediainfo.pc"
-  '';
-
-  meta = with lib; {
-    description = "Shared library for mediainfo";
-    homepage = "https://mediaarea.net/";
-    changelog = "https://mediaarea.net/MediaInfo/ChangeLog";
-    license = licenses.bsd2;
-    platforms = platforms.unix;
-    maintainers = [ maintainers.devhell ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e5b454bfcb0e..9efb1dae6e80 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22629,8 +22629,6 @@ with pkgs;
 
   libmediaart = callPackage ../development/libraries/libmediaart { };
 
-  libmediainfo = callPackage ../development/libraries/libmediainfo { };
-
   libmhash = callPackage ../development/libraries/libmhash { };
 
   libmodbus = callPackage ../development/libraries/libmodbus { };
@@ -33018,10 +33016,6 @@ with pkgs;
   mediaelch-qt5 = libsForQt5.callPackage ../applications/misc/mediaelch { };
   mediaelch-qt6 = qt6Packages.callPackage ../applications/misc/mediaelch { };
 
-  mediainfo = callPackage ../applications/misc/mediainfo { };
-
-  mediainfo-gui = callPackage ../applications/misc/mediainfo-gui { };
-
   mediathekview = callPackage ../applications/video/mediathekview { jre = temurin-bin-20; };
 
   meteo = callPackage ../applications/networking/weather/meteo { };
