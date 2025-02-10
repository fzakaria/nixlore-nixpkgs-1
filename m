From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ctpv: move to pkgs/by-name
Date: Mon, 10 Feb 2025 01:21:52 +0000
Message-ID: <380779.patch.69a56a74ae0f@nixpkgs.nixlore.dev>
In-Reply-To: <380779@nixpkgs.nixlore.dev>
References: <380779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380779/commits/69a56a74ae0f7fa0c3e23f9f9c73c810aed9513b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/file-managers/lf/ctpv.nix | 67 ---------------------
 pkgs/by-name/ct/ctpv/package.nix            | 67 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 67 insertions(+), 69 deletions(-)
 delete mode 100644 pkgs/applications/file-managers/lf/ctpv.nix
 create mode 100644 pkgs/by-name/ct/ctpv/package.nix

diff --git a/pkgs/applications/file-managers/lf/ctpv.nix b/pkgs/applications/file-managers/lf/ctpv.nix
deleted file mode 100644
index 257fd9cc666e..000000000000
--- a/pkgs/applications/file-managers/lf/ctpv.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  makeWrapper,
-  file,
-  openssl,
-  atool,
-  bat,
-  chafa,
-  delta,
-  ffmpeg,
-  ffmpegthumbnailer,
-  fontforge,
-  glow,
-  imagemagick,
-  jq,
-  ueberzug,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ctpv";
-  version = "1.1";
-
-  src = fetchFromGitHub {
-    owner = "NikitaIvanovV";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-3BQi4m44hBmPkJBFNCg6d9YKRbDZwLxdzBb/NDWTQP4=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  buildInputs = [
-    file # libmagic
-    openssl
-  ];
-
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  preFixup = ''
-    wrapProgram $out/bin/ctpv \
-      --prefix PATH ":" "${
-        lib.makeBinPath [
-          atool # for archive files
-          bat
-          chafa # for image files on Wayland
-          delta # for diff files
-          ffmpeg
-          ffmpegthumbnailer
-          fontforge
-          glow # for markdown files
-          imagemagick
-          jq # for json files
-          ueberzug # for image files on X11
-        ]
-      }";
-  '';
-
-  meta = with lib; {
-    description = "File previewer for a terminal";
-    homepage = "https://github.com/NikitaIvanovV/ctpv";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.wesleyjrz ];
-  };
-}
diff --git a/pkgs/by-name/ct/ctpv/package.nix b/pkgs/by-name/ct/ctpv/package.nix
new file mode 100644
index 000000000000..257fd9cc666e
--- /dev/null
+++ b/pkgs/by-name/ct/ctpv/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  file,
+  openssl,
+  atool,
+  bat,
+  chafa,
+  delta,
+  ffmpeg,
+  ffmpegthumbnailer,
+  fontforge,
+  glow,
+  imagemagick,
+  jq,
+  ueberzug,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ctpv";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "NikitaIvanovV";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-3BQi4m44hBmPkJBFNCg6d9YKRbDZwLxdzBb/NDWTQP4=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [
+    file # libmagic
+    openssl
+  ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  preFixup = ''
+    wrapProgram $out/bin/ctpv \
+      --prefix PATH ":" "${
+        lib.makeBinPath [
+          atool # for archive files
+          bat
+          chafa # for image files on Wayland
+          delta # for diff files
+          ffmpeg
+          ffmpegthumbnailer
+          fontforge
+          glow # for markdown files
+          imagemagick
+          jq # for json files
+          ueberzug # for image files on X11
+        ]
+      }";
+  '';
+
+  meta = with lib; {
+    description = "File previewer for a terminal";
+    homepage = "https://github.com/NikitaIvanovV/ctpv";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.wesleyjrz ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9db2ad349c09..02ef5bb2992e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1484,8 +1484,6 @@ with pkgs;
 
   krusader = libsForQt5.callPackage ../applications/file-managers/krusader { };
 
-  ctpv = callPackage ../applications/file-managers/lf/ctpv.nix { };
-
   mc = callPackage ../applications/file-managers/mc {
     inherit (darwin) autoSignDarwinBinariesHook;
   };
