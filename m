From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lazpaint: move to pkgs/by-name
Date: Mon, 21 Oct 2024 10:22:21 +0000
Message-ID: <350204.patch.df56fd90bfd6@nixpkgs.nixlore.dev>
In-Reply-To: <350204@nixpkgs.nixlore.dev>
References: <350204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350204/commits/df56fd90bfd678cb596245317c71043de5e16887
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/lazpaint/default.nix             | 67 -------------------
 pkgs/by-name/la/lazpaint/package.nix          | 67 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 67 insertions(+), 69 deletions(-)
 delete mode 100644 pkgs/applications/graphics/lazpaint/default.nix
 create mode 100644 pkgs/by-name/la/lazpaint/package.nix

diff --git a/pkgs/applications/graphics/lazpaint/default.nix b/pkgs/applications/graphics/lazpaint/default.nix
deleted file mode 100644
index 18f4e8de7fed..000000000000
--- a/pkgs/applications/graphics/lazpaint/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, lazarus, fpc, pango, cairo, glib
-, atk, gtk2, libX11, gdk-pixbuf, python3
-, makeWrapper
-}:
-
-let
-  bgrabitmap = fetchFromGitHub {
-    owner = "bgrabitmap";
-    repo = "bgrabitmap";
-    rev = "2814b069d55f726b9f3b4774d85d00dd72be9c05";
-    hash = "sha256-YibwdhlgjgI30gqYsKchgDPlOSpBiDBDJNlUDFMygGs=";
-  };
-  bgracontrols = fetchFromGitHub {
-    owner = "bgrabitmap";
-    repo = "bgracontrols";
-    rev = "v8.0";
-    hash = "sha256-5L05eGVN+xncd0/0XLFN6EL2ux4aAOsiU0BMoy0dKgg=";
-  };
-in stdenv.mkDerivation rec {
-  pname = "lazpaint";
-  version = "7.2.2-unstable-2024-01-20";
-
-  src = fetchFromGitHub {
-    owner = "bgrabitmap";
-    repo = "lazpaint";
-    rev = "fe54c2e2561c51218a5a2755842ce3fc2e0ebb35";
-    hash = "sha256-LaOTJiS+COJUlyJiN9H2kEKwv5lbJqOHsUXOnb+IQFA=";
-  };
-
-  nativeBuildInputs = [ lazarus fpc makeWrapper ];
-
-  buildInputs = [ pango cairo glib atk gtk2 libX11 gdk-pixbuf ];
-
-  NIX_LDFLAGS = "--as-needed -rpath ${lib.makeLibraryPath buildInputs}";
-
-  preConfigure = ''
-    patchShebangs configure
-  '';
-
-  buildPhase = ''
-    cp -r --no-preserve=mode ${bgrabitmap} bgrabitmap
-    cp -r --no-preserve=mode ${bgracontrols} bgracontrols
-
-    lazbuild --lazarusdir=${lazarus}/share/lazarus \
-      --build-mode=Release \
-      bgrabitmap/bgrabitmap/bgrabitmappack.lpk \
-      bgracontrols/bgracontrols.lpk \
-      lazpaintcontrols/lazpaintcontrols.lpk \
-      lazpaint/lazpaint.lpi
-  '';
-
-  postBuild = ''
-    # Python is needed for scripts
-    wrapProgram $out/bin/lazpaint \
-      --prefix PATH : ${lib.makeBinPath [ python3 ]}
-  '';
-
-  meta = with lib; {
-    description = "Image editor like PaintBrush or Paint.Net";
-    homepage = "https://lazpaint.github.io";
-    downloadPage = "https://github.com/bgrabitmap/lazpaint/";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ aleksana ];
-    mainProgram = "lazpaint";
-  };
-}
diff --git a/pkgs/by-name/la/lazpaint/package.nix b/pkgs/by-name/la/lazpaint/package.nix
new file mode 100644
index 000000000000..18f4e8de7fed
--- /dev/null
+++ b/pkgs/by-name/la/lazpaint/package.nix
@@ -0,0 +1,67 @@
+{ lib, stdenv, fetchFromGitHub, lazarus, fpc, pango, cairo, glib
+, atk, gtk2, libX11, gdk-pixbuf, python3
+, makeWrapper
+}:
+
+let
+  bgrabitmap = fetchFromGitHub {
+    owner = "bgrabitmap";
+    repo = "bgrabitmap";
+    rev = "2814b069d55f726b9f3b4774d85d00dd72be9c05";
+    hash = "sha256-YibwdhlgjgI30gqYsKchgDPlOSpBiDBDJNlUDFMygGs=";
+  };
+  bgracontrols = fetchFromGitHub {
+    owner = "bgrabitmap";
+    repo = "bgracontrols";
+    rev = "v8.0";
+    hash = "sha256-5L05eGVN+xncd0/0XLFN6EL2ux4aAOsiU0BMoy0dKgg=";
+  };
+in stdenv.mkDerivation rec {
+  pname = "lazpaint";
+  version = "7.2.2-unstable-2024-01-20";
+
+  src = fetchFromGitHub {
+    owner = "bgrabitmap";
+    repo = "lazpaint";
+    rev = "fe54c2e2561c51218a5a2755842ce3fc2e0ebb35";
+    hash = "sha256-LaOTJiS+COJUlyJiN9H2kEKwv5lbJqOHsUXOnb+IQFA=";
+  };
+
+  nativeBuildInputs = [ lazarus fpc makeWrapper ];
+
+  buildInputs = [ pango cairo glib atk gtk2 libX11 gdk-pixbuf ];
+
+  NIX_LDFLAGS = "--as-needed -rpath ${lib.makeLibraryPath buildInputs}";
+
+  preConfigure = ''
+    patchShebangs configure
+  '';
+
+  buildPhase = ''
+    cp -r --no-preserve=mode ${bgrabitmap} bgrabitmap
+    cp -r --no-preserve=mode ${bgracontrols} bgracontrols
+
+    lazbuild --lazarusdir=${lazarus}/share/lazarus \
+      --build-mode=Release \
+      bgrabitmap/bgrabitmap/bgrabitmappack.lpk \
+      bgracontrols/bgracontrols.lpk \
+      lazpaintcontrols/lazpaintcontrols.lpk \
+      lazpaint/lazpaint.lpi
+  '';
+
+  postBuild = ''
+    # Python is needed for scripts
+    wrapProgram $out/bin/lazpaint \
+      --prefix PATH : ${lib.makeBinPath [ python3 ]}
+  '';
+
+  meta = with lib; {
+    description = "Image editor like PaintBrush or Paint.Net";
+    homepage = "https://lazpaint.github.io";
+    downloadPage = "https://github.com/bgrabitmap/lazpaint/";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ aleksana ];
+    mainProgram = "lazpaint";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85dc76a96bfc..aaef6e913f9a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30550,8 +30550,6 @@ with pkgs;
     inherit (darwin.apple_sdk_11_0.frameworks) AppKit Cocoa Foundation OpenGL;
   };
 
-  lazpaint = callPackage ../applications/graphics/lazpaint { };
-
   caps = callPackage ../applications/audio/caps { };
 
   lbdb = callPackage ../tools/misc/lbdb { };
