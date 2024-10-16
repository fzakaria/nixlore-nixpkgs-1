From: "lukts30" <llukas21307@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] write_stylus: rename to styluslabs-write-bin
Date: Wed, 16 Oct 2024 06:24:57 +0000
Message-ID: <348969.patch.6d1d00ecec13@nixpkgs.nixlore.dev>
In-Reply-To: <348969@nixpkgs.nixlore.dev>
References: <348969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348969/commits/6d1d00ecec137329b70db0a46944c558bca332f8
X-GitHub-Login: growler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/write_stylus/default.nix         | 62 -------------------
 .../st/styluslabs-write-bin/package.nix       | 62 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 63 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/applications/graphics/write_stylus/default.nix
 create mode 100644 pkgs/by-name/st/styluslabs-write-bin/package.nix

diff --git a/pkgs/applications/graphics/write_stylus/default.nix b/pkgs/applications/graphics/write_stylus/default.nix
deleted file mode 100644
index be20635c5001..000000000000
--- a/pkgs/applications/graphics/write_stylus/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ mkDerivation, stdenv, lib, qtbase, qtsvg, libglvnd, libX11, libXi, fetchurl, makeDesktopItem }:
-let
-  desktopItem = makeDesktopItem {
-    name = "Write";
-    exec = "Write";
-    comment = "A word processor for handwriting";
-    icon = "write_stylus";
-    desktopName = "Write";
-    genericName = "Write";
-    categories = [ "Office" "Graphics" ];
-  };
-in
-mkDerivation rec {
-  pname = "write_stylus";
-  version = "300";
-
-  src = fetchurl {
-    url = "http://www.styluslabs.com/write/write${version}.tar.gz";
-    sha256 = "0h1wf3af7jzp3f3l8mlnshi83d7a4v4y8nfqfai4lmskyicqlz7c";
-  };
-
-  sourceRoot = ".";
-
-  dontBuild = true;
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp -R Write $out/
-    # symlink the binary to bin/
-    ln -s $out/Write/Write $out/bin/Write
-
-    # Create desktop item
-    mkdir -p $out/share/applications
-    ln -s ${desktopItem}/share/applications/* $out/share/applications/
-    mkdir -p $out/share/icons
-    ln -s $out/Write/Write144x144.png $out/share/icons/write_stylus.png
-  '';
-  preFixup = let
-    libPath = lib.makeLibraryPath [
-      qtbase            # libQt5PrintSupport.so.5
-      qtsvg             # libQt5Svg.so.5
-      stdenv.cc.cc.lib  # libstdc++.so.6
-      libglvnd          # libGL.so.1
-      libX11            # libX11.so.6
-      libXi             # libXi.so.6
-    ];
-  in ''
-    patchelf \
-      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-      --set-rpath "${libPath}" \
-      $out/Write/Write
-  '';
-
-  meta = with lib; {
-    homepage = "http://www.styluslabs.com/";
-    description = "Write is a word processor for handwriting";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    platforms = platforms.linux;
-    license = lib.licenses.unfree;
-    maintainers = with maintainers; [ oyren ];
-  };
-}
diff --git a/pkgs/by-name/st/styluslabs-write-bin/package.nix b/pkgs/by-name/st/styluslabs-write-bin/package.nix
new file mode 100644
index 000000000000..4e5ca2af4942
--- /dev/null
+++ b/pkgs/by-name/st/styluslabs-write-bin/package.nix
@@ -0,0 +1,62 @@
+{ stdenv, lib, libsForQt5, libglvnd, libX11, libXi, fetchurl, makeDesktopItem }:
+let
+  desktopItem = makeDesktopItem {
+    name = "Write";
+    exec = "Write";
+    comment = "A word processor for handwriting";
+    icon = "write_stylus";
+    desktopName = "Write";
+    genericName = "Write";
+    categories = [ "Office" "Graphics" ];
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "styluslabs-write-bin";
+  version = "300";
+
+  src = fetchurl {
+    url = "http://www.styluslabs.com/write/write${version}.tar.gz";
+    sha256 = "0h1wf3af7jzp3f3l8mlnshi83d7a4v4y8nfqfai4lmskyicqlz7c";
+  };
+
+  sourceRoot = ".";
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -R Write $out/
+    # symlink the binary to bin/
+    ln -s $out/Write/Write $out/bin/Write
+
+    # Create desktop item
+    mkdir -p $out/share/applications
+    ln -s ${desktopItem}/share/applications/* $out/share/applications/
+    mkdir -p $out/share/icons
+    ln -s $out/Write/Write144x144.png $out/share/icons/write_stylus.png
+  '';
+  preFixup = let
+    libPath = lib.makeLibraryPath [
+      libsForQt5.qtbase # libQt5PrintSupport.so.5
+      libsForQt5.qtsvg  # libQt5Svg.so.5
+      stdenv.cc.cc.lib  # libstdc++.so.6
+      libglvnd          # libGL.so.1
+      libX11            # libX11.so.6
+      libXi             # libXi.so.6
+    ];
+  in ''
+    patchelf \
+      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      --set-rpath "${libPath}" \
+      $out/Write/Write
+  '';
+
+  meta = with lib; {
+    homepage = "http://www.styluslabs.com/";
+    description = "Write is a word processor for handwriting";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    platforms = platforms.linux;
+    license = lib.licenses.unfree;
+    maintainers = with maintainers; [ oyren lukts30 atemu ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 087dab080f6b..beb2e4615302 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1731,6 +1731,7 @@ mapAliases {
   wrapLisp_old = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
   wmii_hg = wmii;
   wrapGAppsHook = wrapGAppsHook3; # Added 2024-03-26
+  write_stylus = styluslabs-write-bin; # Added 2024-10-09
   wxGTK30 = throw "wxGTK30 has been removed from nixpkgs as it has reached end of life"; # Added 2023-03-22
   wxGTK30-gtk2 = wxGTK30; # Added 2022-12-03
   wxGTK30-gtk3 = wxGTK30; # Added 2022-12-03
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 55f814f4e4c9..0ddceb3983bc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33495,8 +33495,6 @@ with pkgs;
 
   wings = callPackage ../applications/graphics/wings { };
 
-  write_stylus = libsForQt5.callPackage ../applications/graphics/write_stylus { };
-
   wlc = callPackage  ../tools/misc/wlc { };
 
   wlclock = callPackage ../applications/misc/wlclock { };
