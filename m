From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] azpainter: migrate to by-name
Date: Tue, 15 Oct 2024 09:35:46 +0000
Message-ID: <348744.patch.2af1a249674b@nixpkgs.nixlore.dev>
In-Reply-To: <348744@nixpkgs.nixlore.dev>
References: <348744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348744/commits/2af1a249674b2a11593368937858a0b825dfeea0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/azpainter/default.nix            | 49 -------------------
 pkgs/by-name/az/azpainter/package.nix         | 49 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 49 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/applications/graphics/azpainter/default.nix
 create mode 100644 pkgs/by-name/az/azpainter/package.nix

diff --git a/pkgs/applications/graphics/azpainter/default.nix b/pkgs/applications/graphics/azpainter/default.nix
deleted file mode 100644
index 8400becbc1cd..000000000000
--- a/pkgs/applications/graphics/azpainter/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib, stdenv, fetchFromGitLab
-, desktop-file-utils, shared-mime-info, ninja, pkg-config
-, libiconv
-, libX11, libXcursor, libXext, libXi
-, freetype, fontconfig
-, libjpeg, libpng, libtiff, libwebp
-, zlib
-}:
-
-stdenv.mkDerivation rec {
-  pname = "azpainter";
-  version = "3.0.9a";
-
-  src = fetchFromGitLab {
-    owner = "azelpg";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-QWXlRbCGDk1DRtePeDM3tnbtkdlhbkn/oNTqHvmtEA4=";
-  };
-
-  nativeBuildInputs = [
-    desktop-file-utils # for update-desktop-database
-    shared-mime-info   # for update-mime-info
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    libX11 libXcursor libXext libXi
-    freetype fontconfig
-    libjpeg libpng libtiff libwebp
-    zlib
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
-
-  preBuild = ''
-    cd build
-  '';
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    description = "Full color painting software for illustration drawing";
-    homepage = "http://azsky2.html.xdomain.jp/soft/azpainter.html";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ dtzWill ];
-    platforms = with platforms; linux ++ darwin;
-    mainProgram = "azpainter";
-  };
-}
diff --git a/pkgs/by-name/az/azpainter/package.nix b/pkgs/by-name/az/azpainter/package.nix
new file mode 100644
index 000000000000..8400becbc1cd
--- /dev/null
+++ b/pkgs/by-name/az/azpainter/package.nix
@@ -0,0 +1,49 @@
+{ lib, stdenv, fetchFromGitLab
+, desktop-file-utils, shared-mime-info, ninja, pkg-config
+, libiconv
+, libX11, libXcursor, libXext, libXi
+, freetype, fontconfig
+, libjpeg, libpng, libtiff, libwebp
+, zlib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "azpainter";
+  version = "3.0.9a";
+
+  src = fetchFromGitLab {
+    owner = "azelpg";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-QWXlRbCGDk1DRtePeDM3tnbtkdlhbkn/oNTqHvmtEA4=";
+  };
+
+  nativeBuildInputs = [
+    desktop-file-utils # for update-desktop-database
+    shared-mime-info   # for update-mime-info
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    libX11 libXcursor libXext libXi
+    freetype fontconfig
+    libjpeg libpng libtiff libwebp
+    zlib
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
+
+  preBuild = ''
+    cd build
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Full color painting software for illustration drawing";
+    homepage = "http://azsky2.html.xdomain.jp/soft/azpainter.html";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dtzWill ];
+    platforms = with platforms; linux ++ darwin;
+    mainProgram = "azpainter";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a0b24c7f13ef..7ef41b31056b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28154,8 +28154,6 @@ with pkgs;
 
   ax25-tools = callPackage ../applications/radio/ax25-tools { };
 
-  azpainter = callPackage ../applications/graphics/azpainter { };
-
   bambootracker = libsForQt5.callPackage ../applications/audio/bambootracker {
     stdenv = if stdenv.hostPlatform.isDarwin then
       darwin.apple_sdk_11_0.stdenv
