From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] peazip: moved to by-name
Date: Sun, 27 Oct 2024 16:46:00 +0000
Message-ID: <351702.patch.b6611fea57e0@nixpkgs.nixlore.dev>
In-Reply-To: <351702@nixpkgs.nixlore.dev>
References: <351702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351702/commits/b6611fea57e0fa4652b7502b04754b79d070dce6
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/peazip/package.nix      | 110 ++++++++++++++++++++++++
 pkgs/tools/archivers/peazip/default.nix | 110 ------------------------
 pkgs/top-level/all-packages.nix         |   2 -
 3 files changed, 110 insertions(+), 112 deletions(-)
 create mode 100644 pkgs/by-name/pe/peazip/package.nix
 delete mode 100644 pkgs/tools/archivers/peazip/default.nix

diff --git a/pkgs/by-name/pe/peazip/package.nix b/pkgs/by-name/pe/peazip/package.nix
new file mode 100644
index 000000000000..953fc886632f
--- /dev/null
+++ b/pkgs/by-name/pe/peazip/package.nix
@@ -0,0 +1,110 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, libsForQt5
+, fpc
+, lazarus
+, xorg
+, libqt5pas
+, runCommand
+, _7zz
+, archiver
+, brotli
+, upx
+, zpaq
+, zstd
+}:
+
+stdenv.mkDerivation rec {
+  pname = "peazip";
+  version = "10.0.0";
+
+  src = fetchFromGitHub {
+    owner = "peazip";
+    repo = pname;
+    rev = version;
+    hash = "sha256-dxFGYMq1L7oRGUAfshLTBCXrYL6lzJPu5qIItrjeE5c=";
+  };
+  sourceRoot = "${src.name}/peazip-sources";
+
+  postPatch = ''
+    # set it to use compression programs from $PATH
+    substituteInPlace dev/peach.pas --replace "  HSYSBIN       = 0;" "  HSYSBIN       = 2;"
+  '';
+
+  nativeBuildInputs = [
+    libsForQt5.wrapQtAppsHook
+    lazarus
+    fpc
+  ];
+
+  buildInputs = [
+    xorg.libX11
+    libqt5pas
+  ];
+
+  NIX_LDFLAGS = "--as-needed -rpath ${lib.makeLibraryPath buildInputs}";
+
+  buildPhase = ''
+    # lazarus tries to create files in $HOME/.lazarus
+    export HOME=$(mktemp -d)
+    pushd dev
+    lazbuild --lazarusdir=${lazarus}/share/lazarus --add-package metadarkstyle/metadarkstyle.lpk
+    lazbuild --lazarusdir=${lazarus}/share/lazarus --widgetset=qt5 --build-all project_pea.lpi
+    lazbuild --lazarusdir=${lazarus}/share/lazarus --widgetset=qt5 --build-all project_peach.lpi
+    popd
+  '';
+
+  # peazip looks for the "7z", not "7zz"
+  _7z = runCommand "7z" {} ''
+    mkdir -p $out/bin
+    ln -s ${_7zz}/bin/7zz $out/bin/7z
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D dev/{pea,peazip} -t $out/lib/peazip
+    wrapProgram $out/lib/peazip/peazip --prefix PATH : ${lib.makeBinPath [
+      _7z
+      archiver
+      brotli
+      upx
+      zpaq
+      zstd
+    ]}
+    mkdir -p $out/bin
+    ln -s $out/lib/peazip/{pea,peazip} $out/bin/
+
+    mkdir -p $out/share/peazip $out/lib/peazip/res/share
+    ln -s $out/share/peazip $out/lib/peazip/res/share
+    cp -r res/share/{icons,lang,themes,presets} $out/share/peazip/
+    # Install desktop entries
+    install -D res/share/batch/freedesktop_integration/*.desktop -t $out/share/applications
+    # Install desktop entries's icons
+    mkdir -p $out/share/icons/hicolor/256x256/apps
+    ln -s $out/share/peazip/icons/peazip.png -t $out/share/icons/hicolor/256x256/apps/
+    mkdir $out/share/icons/hicolor/256x256/mimetypes
+    ln -s $out/share/peazip/icons/peazip_{7z,zip,cd}.png $out/share/icons/hicolor/256x256/mimetypes/
+    mkdir $out/share/icons/hicolor/256x256/actions
+    ln -s $out/share/peazip/icons/peazip_{add,extract,convert}.png $out/share/icons/hicolor/256x256/actions/
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Cross-platform file and archive manager";
+    longDescription = ''
+      Free Zip / Unzip software and Rar file extractor. Cross-platform file and archive manager.
+
+      Features volume spanning, compression, authenticated encryption.
+
+      Supports 7Z, 7-Zip sfx, ACE, ARJ, Brotli, BZ2, CAB, CHM, CPIO, DEB, GZ, ISO, JAR, LHA/LZH, NSIS, OOo, PEA, RAR, RPM, split, TAR, Z, ZIP, ZIPX, Zstandard.
+    '';
+    license = licenses.gpl3Only;
+    homepage = "https://peazip.github.io";
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ annaaurora ];
+    mainProgram = "peazip";
+  };
+}
diff --git a/pkgs/tools/archivers/peazip/default.nix b/pkgs/tools/archivers/peazip/default.nix
deleted file mode 100644
index fa8955c8cbdf..000000000000
--- a/pkgs/tools/archivers/peazip/default.nix
+++ /dev/null
@@ -1,110 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, wrapQtAppsHook
-, fpc
-, lazarus
-, xorg
-, libqt5pas
-, runCommand
-, _7zz
-, archiver
-, brotli
-, upx
-, zpaq
-, zstd
-}:
-
-stdenv.mkDerivation rec {
-  pname = "peazip";
-  version = "10.0.0";
-
-  src = fetchFromGitHub {
-    owner = "peazip";
-    repo = pname;
-    rev = version;
-    hash = "sha256-dxFGYMq1L7oRGUAfshLTBCXrYL6lzJPu5qIItrjeE5c=";
-  };
-  sourceRoot = "${src.name}/peazip-sources";
-
-  postPatch = ''
-    # set it to use compression programs from $PATH
-    substituteInPlace dev/peach.pas --replace "  HSYSBIN       = 0;" "  HSYSBIN       = 2;"
-  '';
-
-  nativeBuildInputs = [
-    wrapQtAppsHook
-    lazarus
-    fpc
-  ];
-
-  buildInputs = [
-    xorg.libX11
-    libqt5pas
-  ];
-
-  NIX_LDFLAGS = "--as-needed -rpath ${lib.makeLibraryPath buildInputs}";
-
-  buildPhase = ''
-    # lazarus tries to create files in $HOME/.lazarus
-    export HOME=$(mktemp -d)
-    pushd dev
-    lazbuild --lazarusdir=${lazarus}/share/lazarus --add-package metadarkstyle/metadarkstyle.lpk
-    lazbuild --lazarusdir=${lazarus}/share/lazarus --widgetset=qt5 --build-all project_pea.lpi
-    lazbuild --lazarusdir=${lazarus}/share/lazarus --widgetset=qt5 --build-all project_peach.lpi
-    popd
-  '';
-
-  # peazip looks for the "7z", not "7zz"
-  _7z = runCommand "7z" {} ''
-    mkdir -p $out/bin
-    ln -s ${_7zz}/bin/7zz $out/bin/7z
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D dev/{pea,peazip} -t $out/lib/peazip
-    wrapProgram $out/lib/peazip/peazip --prefix PATH : ${lib.makeBinPath [
-      _7z
-      archiver
-      brotli
-      upx
-      zpaq
-      zstd
-    ]}
-    mkdir -p $out/bin
-    ln -s $out/lib/peazip/{pea,peazip} $out/bin/
-
-    mkdir -p $out/share/peazip $out/lib/peazip/res/share
-    ln -s $out/share/peazip $out/lib/peazip/res/share
-    cp -r res/share/{icons,lang,themes,presets} $out/share/peazip/
-    # Install desktop entries
-    install -D res/share/batch/freedesktop_integration/*.desktop -t $out/share/applications
-    # Install desktop entries's icons
-    mkdir -p $out/share/icons/hicolor/256x256/apps
-    ln -s $out/share/peazip/icons/peazip.png -t $out/share/icons/hicolor/256x256/apps/
-    mkdir $out/share/icons/hicolor/256x256/mimetypes
-    ln -s $out/share/peazip/icons/peazip_{7z,zip,cd}.png $out/share/icons/hicolor/256x256/mimetypes/
-    mkdir $out/share/icons/hicolor/256x256/actions
-    ln -s $out/share/peazip/icons/peazip_{add,extract,convert}.png $out/share/icons/hicolor/256x256/actions/
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Cross-platform file and archive manager";
-    longDescription = ''
-      Free Zip / Unzip software and Rar file extractor. Cross-platform file and archive manager.
-
-      Features volume spanning, compression, authenticated encryption.
-
-      Supports 7Z, 7-Zip sfx, ACE, ARJ, Brotli, BZ2, CAB, CHM, CPIO, DEB, GZ, ISO, JAR, LHA/LZH, NSIS, OOo, PEA, RAR, RPM, split, TAR, Z, ZIP, ZIPX, Zstandard.
-    '';
-    license = licenses.gpl3Only;
-    homepage = "https://peazip.github.io";
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ annaaurora ];
-    mainProgram = "peazip";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 08e2a77c105d..fd226bb53da9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31698,8 +31698,6 @@ with pkgs;
     stdenv = gccStdenv;
   };
 
-  peazip = libsForQt5.callPackage ../tools/archivers/peazip { };
-
   peek = callPackage ../applications/video/peek { };
 
   peertube = callPackage ../servers/peertube {
