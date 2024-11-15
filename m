From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conda: 4.11.0 -> 24.9.2
Date: Fri, 15 Nov 2024 18:31:22 +0000
Message-ID: <356246.patch.b8f5c0eaeeb1@nixpkgs.nixlore.dev>
In-Reply-To: <356246@nixpkgs.nixlore.dev>
References: <356246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356246/commits/b8f5c0eaeeb13bcec14c4ee4d420b6c0646ad4f6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conda/package.nix | 159 +++++++++++++++++-------------
 1 file changed, 91 insertions(+), 68 deletions(-)

diff --git a/pkgs/by-name/co/conda/package.nix b/pkgs/by-name/co/conda/package.nix
index 57317416651a..468dd2822aaf 100644
--- a/pkgs/by-name/co/conda/package.nix
+++ b/pkgs/by-name/co/conda/package.nix
@@ -1,20 +1,32 @@
-{ lib
-, stdenv
-, fetchurl
-, runCommand
-, makeWrapper
-, buildFHSEnv
-, libselinux
-, libarchive
-, libGL
-, xorg
-, zlib
-# Conda installs its packages and environments under this directory
-, installationPath ? "~/.conda"
-# Conda manages most pkgs itself, but expects a few to be on the system.
-, condaDeps ? [ stdenv.cc xorg.libSM xorg.libICE xorg.libX11 xorg.libXau xorg.libXi xorg.libXrender libselinux libGL zlib]
-# Any extra nixpkgs you'd like available in the FHS env for Conda to use
-, extraPkgs ? [ ]
+{
+  lib,
+  stdenv,
+  fetchurl,
+  runCommand,
+  makeWrapper,
+  buildFHSEnv,
+  libselinux,
+  libarchive,
+  libGL,
+  xorg,
+  zlib,
+  # Conda installs its packages and environments under this directory
+  installationPath ? "~/.conda",
+  # Conda manages most pkgs itself, but expects a few to be on the system.
+  condaDeps ? [
+    stdenv.cc
+    xorg.libSM
+    xorg.libICE
+    xorg.libX11
+    xorg.libXau
+    xorg.libXi
+    xorg.libXrender
+    libselinux
+    libGL
+    zlib
+  ],
+  # Any extra nixpkgs you'd like available in the FHS env for Conda to use
+  extraPkgs ? [ ],
 }:
 
 # How to use this package?
@@ -31,10 +43,10 @@
 # $ conda-shell
 # $ conda install spyder
 let
-  version = "4.11.0";
+  version = "24.9.2";
   src = fetchurl {
-      url = "https://repo.continuum.io/miniconda/Miniconda3-py39_${version}-Linux-x86_64.sh";
-      sha256 = "sha256-TunDqlMynNemO0mHfAurtJsZt+WvKYB7eTp2vbHTYrQ=";
+    url = "https://repo.anaconda.com/miniconda/Miniconda3-py312_${version}-0-Linux-x86_64.sh";
+    sha256 = "sha256-jZNrpgAwDgjso9h03uiMYcbzkwNZeytmuu5Ur097QSI=";
   };
   conda = (
     let
@@ -42,56 +54,67 @@ let
         zlib # libz.so.1
       ];
     in
-      runCommand "conda-install" { nativeBuildInputs = [ makeWrapper ]; buildInputs = [ zlib]; }
-        # on line 10, we have 'unset LD_LIBRARY_PATH'
-        # we have to comment it out however in a way that the number of bytes in the
-        # file does not change. So we replace the 'u' in the line with a '#'
-        # The reason is that the binary payload is encoded as number
-        # of bytes from the top of the installer script
-        # and unsetting the library path prevents the zlib library from being discovered
-        ''
-          mkdir -p $out/bin
+    runCommand "conda-install"
+      {
+        nativeBuildInputs = [ makeWrapper ];
+        buildInputs = [ zlib ];
+      }
+      # on line 10, we have 'unset LD_LIBRARY_PATH'
+      # we have to comment it out however in a way that the number of bytes in the
+      # file does not change. So we replace the 'u' in the line with a '#'
+      # The reason is that the binary payload is encoded as number
+      # of bytes from the top of the installer script
+      # and unsetting the library path prevents the zlib library from being discovered
+      ''
+        mkdir -p $out/bin
 
-          sed 's/unset LD_LIBRARY_PATH/#nset LD_LIBRARY_PATH/' ${src} > $out/bin/miniconda-installer.sh
-          chmod +x $out/bin/miniconda-installer.sh
+        sed 's/unset LD_LIBRARY_PATH/#nset LD_LIBRARY_PATH/' ${src} > $out/bin/miniconda-installer.sh
+        chmod +x $out/bin/miniconda-installer.sh
 
-          makeWrapper                            \
-            $out/bin/miniconda-installer.sh      \
-            $out/bin/conda-install               \
-            --add-flags "-p ${installationPath}" \
-            --add-flags "-b"                     \
-            --prefix "LD_LIBRARY_PATH" : "${libPath}"
-        '');
+        makeWrapper                            \
+          $out/bin/miniconda-installer.sh      \
+          $out/bin/conda-install               \
+          --add-flags "-p ${installationPath}" \
+          --add-flags "-b"                     \
+          --prefix "LD_LIBRARY_PATH" : "${libPath}"
+      ''
+  );
 in
-  buildFHSEnv {
-    name = "conda-shell";
-    targetPkgs = pkgs: (builtins.concatLists [ [ conda ] condaDeps extraPkgs]);
-    profile = ''
-      # Add conda to PATH
-      export PATH=${installationPath}/bin:$PATH
-      # Paths for gcc if compiling some C sources with pip
-      export NIX_CFLAGS_COMPILE="-I${installationPath}/include"
-      export NIX_CFLAGS_LINK="-L${installationPath}lib"
-      # Some other required environment variables
-      export FONTCONFIG_FILE=/etc/fonts/fonts.conf
-      export QTCOMPOSE=${xorg.libX11}/share/X11/locale
-      export LIBARCHIVE=${libarchive.lib}/lib/libarchive.so
-      # Allows `conda activate` to work properly
-      condaSh=${installationPath}/etc/profile.d/conda.sh
-      if [ ! -f $condaSh ]; then
-        conda-install
-      fi
-      source $condaSh
-    '';
+buildFHSEnv {
+  name = "conda-shell";
+  targetPkgs =
+    pkgs:
+    (builtins.concatLists [
+      [ conda ]
+      condaDeps
+      extraPkgs
+    ]);
+  profile = ''
+    # Add conda to PATH
+    export PATH=${installationPath}/bin:$PATH
+    # Paths for gcc if compiling some C sources with pip
+    export NIX_CFLAGS_COMPILE="-I${installationPath}/include"
+    export NIX_CFLAGS_LINK="-L${installationPath}lib"
+    # Some other required environment variables
+    export FONTCONFIG_FILE=/etc/fonts/fonts.conf
+    export QTCOMPOSE=${xorg.libX11}/share/X11/locale
+    export LIBARCHIVE=${libarchive.lib}/lib/libarchive.so
+    # Allows `conda activate` to work properly
+    condaSh=${installationPath}/etc/profile.d/conda.sh
+    if [ ! -f $condaSh ]; then
+      conda-install
+    fi
+    source $condaSh
+  '';
 
-    runScript = "bash -l";
+  runScript = "bash -l";
 
-    meta = {
-      description = "Conda is a package manager for Python";
-      mainProgram = "conda-shell";
-      homepage = "https://conda.io/";
-      platforms = lib.platforms.linux;
-      license = lib.licenses.bsd3;
-      maintainers = with lib.maintainers; [ jluttine bhipple ];
-    };
-  }
+  meta = {
+    description = "Conda is a package manager for Python";
+    mainProgram = "conda-shell";
+    homepage = "https://conda.io/";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ jluttine ];
+  };
+}
