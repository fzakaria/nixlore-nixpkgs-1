From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lsd2dsl: migrate to by-name
Date: Thu, 22 Feb 2024 23:41:48 +0000
Message-ID: <290728.patch.52eace11d2ea@nixpkgs.nixlore.dev>
In-Reply-To: <290728@nixpkgs.nixlore.dev>
References: <290728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290728/commits/52eace11d2ea1fb7863cb06756b6a45c01303bcd
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/lsd2dsl/default.nix | 45 ----------------------
 pkgs/by-name/ls/lsd2dsl/package.nix        | 45 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 45 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/applications/misc/lsd2dsl/default.nix
 create mode 100644 pkgs/by-name/ls/lsd2dsl/package.nix

diff --git a/pkgs/applications/misc/lsd2dsl/default.nix b/pkgs/applications/misc/lsd2dsl/default.nix
deleted file mode 100644
index b46c6ea2afa3..000000000000
--- a/pkgs/applications/misc/lsd2dsl/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib, stdenv, mkDerivation, fetchFromGitHub
-, makeDesktopItem, copyDesktopItems, cmake
-, boost, libvorbis, libsndfile, minizip, gtest, qtwebkit }:
-
-mkDerivation rec {
-  pname = "lsd2dsl";
-  version = "0.5.4";
-
-  src = fetchFromGitHub {
-    owner = "nongeneric";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-PLgfsVVrNBTxI4J0ukEOFRoBkbmB55/sLNn5KyiHeAc=";
-  };
-
-  nativeBuildInputs = [ cmake ] ++ lib.optional stdenv.isLinux copyDesktopItems;
-
-  buildInputs = [ boost libvorbis libsndfile minizip gtest qtwebkit ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=unused-result -Wno-error=missing-braces";
-
-  desktopItems = lib.singleton (makeDesktopItem {
-    name = "lsd2dsl";
-    exec = "lsd2dsl-qtgui";
-    desktopName = "lsd2dsl";
-    genericName = "lsd2dsl";
-    comment = meta.description;
-    categories = [ "Dictionary" "FileTools" "Qt" ];
-  });
-
-  installPhase = ''
-    install -Dm755 console/lsd2dsl gui/lsd2dsl-qtgui -t $out/bin
-  '';
-
-  meta = with lib; {
-    homepage = "https://rcebits.com/lsd2dsl/";
-    description = "Lingvo dictionaries decompiler";
-    longDescription = ''
-      A decompiler for ABBYY Lingvo’s proprietary dictionaries.
-    '';
-    license = licenses.mit;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/ls/lsd2dsl/package.nix b/pkgs/by-name/ls/lsd2dsl/package.nix
new file mode 100644
index 000000000000..40907c2c0e9d
--- /dev/null
+++ b/pkgs/by-name/ls/lsd2dsl/package.nix
@@ -0,0 +1,45 @@
+{ lib, stdenv, fetchFromGitHub
+, makeDesktopItem, copyDesktopItems, cmake
+, boost, libvorbis, libsndfile, minizip, gtest, qt5 }:
+
+stdenv.mkDerivation rec {
+  pname = "lsd2dsl";
+  version = "0.5.4";
+
+  src = fetchFromGitHub {
+    owner = "nongeneric";
+    repo = "lsd2dsl";
+    rev = "v${version}";
+    sha256 = "sha256-PLgfsVVrNBTxI4J0ukEOFRoBkbmB55/sLNn5KyiHeAc=";
+  };
+
+  nativeBuildInputs = [ cmake qt5.wrapQtAppsHook ] ++ lib.optional stdenv.isLinux copyDesktopItems;
+
+  buildInputs = [ boost libvorbis libsndfile minizip gtest qt5.qtwebkit ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=unused-result -Wno-error=missing-braces";
+
+  desktopItems = lib.singleton (makeDesktopItem {
+    name = "lsd2dsl";
+    exec = "lsd2dsl-qtgui";
+    desktopName = "lsd2dsl";
+    genericName = "lsd2dsl";
+    comment = meta.description;
+    categories = [ "Dictionary" "FileTools" "Qt" ];
+  });
+
+  installPhase = ''
+    install -Dm755 console/lsd2dsl gui/lsd2dsl-qtgui -t $out/bin
+  '';
+
+  meta = with lib; {
+    homepage = "https://rcebits.com/lsd2dsl/";
+    description = "Lingvo dictionaries decompiler";
+    longDescription = ''
+      A decompiler for ABBYY Lingvo’s proprietary dictionaries.
+    '';
+    license = licenses.mit;
+    maintainers = with maintainers; [ sikmir ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index da5c8d5e0b37..236dd723eaae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33251,8 +33251,6 @@ with pkgs;
 
   loxodo = callPackage ../applications/misc/loxodo { };
 
-  lsd2dsl = libsForQt5.callPackage ../applications/misc/lsd2dsl { };
-
   lrzsz = callPackage ../tools/misc/lrzsz { };
 
   lsp-plugins = callPackage ../applications/audio/lsp-plugins { php = php81; };
