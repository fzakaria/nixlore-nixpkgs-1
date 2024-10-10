From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] wolfram: rename from mathematica for version >= 14.1.0
Date: Thu, 10 Oct 2024 04:09:57 +0000
Message-ID: <347648.patch.512b0167478a@nixpkgs.nixlore.dev>
In-Reply-To: <347648@nixpkgs.nixlore.dev>
References: <347648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347648/commits/512b0167478ab2dae3e2c0b07b986d510157561b
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/mathematica/default.nix      |  77 -------
 .../science/math/mathematica/generic.nix      | 212 ------------------
 .../science/math/mathematica/versions.nix     | 179 ---------------
 .../science/math/wolfram/default.nix          |  86 +++++++
 .../science/math/wolfram/generic.nix          | 212 ++++++++++++++++++
 .../science/math/wolfram/versions.nix         | 179 +++++++++++++++
 pkgs/top-level/all-packages.nix               |  28 ++-
 7 files changed, 501 insertions(+), 472 deletions(-)
 delete mode 100644 pkgs/applications/science/math/mathematica/default.nix
 delete mode 100644 pkgs/applications/science/math/mathematica/generic.nix
 delete mode 100644 pkgs/applications/science/math/mathematica/versions.nix
 create mode 100644 pkgs/applications/science/math/wolfram/default.nix
 create mode 100644 pkgs/applications/science/math/wolfram/generic.nix
 create mode 100644 pkgs/applications/science/math/wolfram/versions.nix

diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
deleted file mode 100644
index 9d0a308f4435..000000000000
--- a/pkgs/applications/science/math/mathematica/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{ callPackage
-, config
-, lib
-, cudaPackages
-, cudaSupport ? config.cudaSupport
-, lang ? "en"
-, webdoc ? false
-, version ? null
-/*
-If you wish to completely override the src, use:
-my_mathematica = mathematica.override {
-  source = pkgs.requireFile {
-    name = "Mathematica_XX.X.X_BNDL_LINUX.sh";
-    # Get this hash via a command similar to this:
-    # nix-store --query --hash \
-    # $(nix store add-path Mathematica_XX.X.X_BNDL_LINUX.sh --name 'Mathematica_XX.X.X_BNDL_LINUX.sh')
-    sha256 = "0000000000000000000000000000000000000000000000000000";
-    message = ''
-      Your override for Mathematica includes a different src for the installer,
-      and it is missing.
-    '';
-    hashMode = "recursive";
-  };
-}
-*/
-, source ? null
-}:
-
-let versions = callPackage ./versions.nix { };
-
-    matching-versions =
-      lib.sort (v1: v2: lib.versionAtLeast v1.version v2.version) (lib.filter
-        (v: v.lang == lang
-            && (version == null || isMatching v.version version)
-            && matchesDoc v)
-        versions);
-
-    found-version =
-      if matching-versions == []
-      then throw ("No registered Mathematica version found to match"
-                  + " version=${toString version} and language=${lang},"
-                  + " ${if webdoc
-                        then "using web documentation"
-                        else "and with local documentation"}")
-      else lib.head matching-versions;
-
-    isMatching = v1: v2:
-      let as      = lib.splitVersion v1;
-          bs      = lib.splitVersion v2;
-          n       = lib.min (lib.length as) (lib.length bs);
-          sublist = l: lib.sublist 0 n l;
-      in lib.compareLists lib.compare (sublist as) (sublist bs) == 0;
-
-    matchesDoc = v:
-      builtins.match (if webdoc
-                      then ".*[0-9]_LIN(UX)?.sh"
-                      else ".*_B[Nn][Dd][Ll].sh") v.src.name != null;
-
-in
-
-callPackage ./generic.nix {
-  inherit cudaSupport cudaPackages;
-  inherit (found-version) version lang;
-  src = if source == null then found-version.src else source;
-  name = ("mathematica"
-          + lib.optionalString cudaSupport "-cuda"
-          + "-${found-version.version}"
-          + lib.optionalString (lang != "en") "-${lang}");
-  meta = with lib; {
-    description = "Wolfram Mathematica computational software system";
-    homepage = "http://www.wolfram.com/mathematica/";
-    license = licenses.unfree;
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    maintainers = with maintainers; [ herberteuler rafaelrc chewblacka ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/applications/science/math/mathematica/generic.nix b/pkgs/applications/science/math/mathematica/generic.nix
deleted file mode 100644
index 6bf899230812..000000000000
--- a/pkgs/applications/science/math/mathematica/generic.nix
+++ /dev/null
@@ -1,212 +0,0 @@
-{ addDriverRunpath
-, autoPatchelfHook
-, lib
-, makeWrapper
-, requireFile
-, runCommand
-, stdenv
-, symlinkJoin
-# arguments from default.nix
-, lang
-, meta
-, name
-, src
-, version
-# dependencies
-, alsa-lib
-, cudaPackages
-, cups
-, dbus
-, flite
-, fontconfig
-, freetype
-, gcc-unwrapped
-, glib
-, gmpxx
-, keyutils
-, libGL
-, libGLU
-, libpcap
-, libtins
-, libuuid
-, libxkbcommon
-, libxml2
-, llvmPackages_12
-, matio
-, mpfr
-, ncurses
-, opencv4
-, openjdk11
-, openssl
-, pciutils
-, tre
-, unixODBC
-, xcbutilimage
-, xcbutilkeysyms
-, xkeyboard_config
-, xorg
-, zlib
-# options
-, cudaSupport
-}:
-
-let cudaEnv = symlinkJoin {
-      name = "mathematica-cuda-env";
-      paths = with cudaPackages; [
-        cuda_cudart cuda_nvcc libcublas libcufft libcurand libcusparse
-      ];
-      postBuild = ''
-        if [ ! -e $out/lib/libcuda.so ]; then
-            ln -s ${addDriverRunpath.driverLink}/lib/libcuda.so $out/lib
-        fi
-        ln -s lib $out/lib64
-      '';
-    };
-
-in stdenv.mkDerivation {
-  inherit meta name src version;
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    makeWrapper
-  ] ++ lib.optional cudaSupport addDriverRunpath;
-
-  buildInputs = [
-    alsa-lib
-    cups.lib
-    dbus
-    flite
-    fontconfig
-    freetype
-    glib
-    gmpxx
-    keyutils.lib
-    libGL
-    libGLU
-    libpcap
-    libtins
-    libuuid
-    libxkbcommon
-    libxml2
-    llvmPackages_12.libllvm.lib
-    matio
-    mpfr
-    ncurses
-    opencv4
-    openjdk11
-    openssl
-    pciutils
-    tre
-    unixODBC
-    xcbutilimage
-    xcbutilkeysyms
-    xkeyboard_config
-  ] ++ (with xorg; [
-    libICE
-    libSM
-    libX11
-    libXScrnSaver
-    libXcomposite
-    libXcursor
-    libXdamage
-    libXext
-    libXfixes
-    libXi
-    libXinerama
-    libXmu
-    libXrandr
-    libXrender
-    libXtst
-    libxcb
-  ]) ++ lib.optional cudaSupport cudaEnv;
-
-  wrapProgramFlags = [
-    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
-      dbus
-      gcc-unwrapped.lib
-      zlib
-    ]}"
-    "--prefix PATH : ${lib.makeBinPath [ stdenv.cc ]}"
-    # Fix libQt errors - #96490
-    "--set USE_WOLFRAM_LD_LIBRARY_PATH 1"
-    # Fix xkeyboard config path for Qt
-    "--set QT_XKB_CONFIG_ROOT ${xkeyboard_config}/share/X11/xkb"
-    # if wayland isn't supported we fail over to xcb
-    # see https://github.com/qt/qtbase/blob/35d0f012ee9b95e8cf3563a41d710ff3c023d841/src/gui/kernel/qguiapplication.cpp#L1218
-    "--set QT_QPA_PLATFORM wayland;xcb"
-  ] ++ lib.optionals cudaSupport [
-    "--set CUDA_PATH ${cudaEnv}"
-    "--set NVIDIA_DRIVER_LIBRARY_PATH ${addDriverRunpath.driverLink}/lib/libnvidia-tls.so"
-    "--set CUDA_LIBRARY_PATH ${addDriverRunpath.driverLink}/lib/libcuda.so"
-  ];
-
-  unpackPhase = ''
-    runHook preUnpack
-
-    # Find offset from file
-    offset=$(${stdenv.shell} -c "$(grep -axm1 -e 'offset=.*' $src); echo \$offset" $src)
-    tail -c +$(($offset + 1)) $src | tar -xf -
-
-    runHook postUnpack
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    cd "$TMPDIR/Unix/Installer"
-
-    mkdir -p "$out/lib/udev/rules.d"
-
-    # Set name of installer file
-    if [ -f "MathInstaller" ]; then
-      INSTALLER="MathInstaller"
-    else
-      INSTALLER="WolframInstaller"
-    fi
-    # Patch Installer's shebangs and udev rules dir
-    patchShebangs $INSTALLER
-    substituteInPlace $INSTALLER \
-      --replace /etc/udev/rules.d $out/lib/udev/rules.d
-
-    # Remove PATH restriction, root and avahi daemon checks, and hostname call
-    sed -i '
-      s/^\s*PATH=/# &/
-      s/isRoot="false"/# &/
-      s/^\s*checkAvahiDaemon$/:/
-      s/^\s*installBundledInstall$/:/
-      s/`hostname`/""/
-    ' $INSTALLER
-
-    # NOTE: some files placed under HOME may be useful
-    XDG_DATA_HOME="$out/share" HOME="$TMPDIR/home" vernierLink=y \
-      ./$INSTALLER -execdir="$out/bin" -targetdir="$out/libexec/Mathematica" -auto -verbose -createdir=y
-
-    # Check if Installer produced any errors
-    errLog="$out/libexec/Mathematica/InstallErrors"
-    if [ -f "$errLog" ]; then
-      echo "Installation errors:"
-      cat "$errLog"
-      return 1
-    fi
-
-    runHook postInstall
-  '';
-
-  preFixup = ''
-    for bin in $out/libexec/Mathematica/Executables/*; do
-      wrapProgram "$bin" ''${wrapProgramFlags[@]}
-    done
-  '';
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  # This is primarily an IO bound build; there's little benefit to building remotely
-  preferLocalBuild = true;
-
-  # All binaries are already stripped
-  dontStrip = true;
-
-  # NOTE: Some deps are still not found; ignore for now
-  autoPatchelfIgnoreMissingDeps = true;
-}
diff --git a/pkgs/applications/science/math/mathematica/versions.nix b/pkgs/applications/science/math/mathematica/versions.nix
deleted file mode 100644
index a88aca6f12a8..000000000000
--- a/pkgs/applications/science/math/mathematica/versions.nix
+++ /dev/null
@@ -1,179 +0,0 @@
-{ lib, requireFile }:
-
-/*
- * To calculate the hash of an installer, use a command like this:
- *
- *   nix --extra-experimental-features nix-command hash file <installer-file>
- */
-
-let versions = [
-  {
-    version = "14.1.0";
-    lang = "en";
-    language = "English";
-    sha256 = "sha256-PCpjwqA6NC+iwvYxddYBlmF5+vl76r+MoIYAL91WFns=";
-    installer = "Wolfram_14.1.0_LIN.sh";
-  }
-  {
-    version = "14.1.0";
-    lang = "en";
-    language = "English";
-    sha256 = "sha256-pnu60Pv3xo3+MAkDLiU3yTPVbbQ00diV45vSVL8B310=";
-    installer = "Wolfram_14.1.0_LIN_Bndl.sh";
-  }
-  {
-    version = "14.0.0";
-    lang = "en";
-    language = "English";
-    sha256 = "sha256-NzMhGQZq6o6V4UdtJxUH/yyP2s7wjTR86SRA7lW7JfI=";
-    installer = "Mathematica_14.0.0_LINUX.sh";
-  }
-  {
-    version = "14.0.0";
-    lang = "en";
-    language = "English";
-    sha256 = "sha256-UrcBEg6G6nbVX++X0z0oG5JjieXL0AquAqtjzY5EBn4=";
-    installer = "Mathematica_14.0.0_BNDL_LINUX.sh";
-  }
-  {
-    version = "13.3.1";
-    lang = "en";
-    language = "English";
-    sha256 = "sha256-0+mYVGiF4Qn3eiLIoINSHVIqT8GtlBPFRYIOF+nHyQo=";
-    installer = "Mathematica_13.3.1_LINUX.sh";
-  }
-  {
-    version = "13.3.1";
-    lang = "en";
-    language = "English";
-    sha256 = "sha256-03R4s05fmTcZnlZIMSI6xlLER58MIoccoCr27F8BXOk=";
-    installer = "Mathematica_13.3.1_BNDL_LINUX.sh";
-  }
-  {
-    version = "13.3.0";
-    lang = "en";
-    language = "English";
-    sha256 = "sha256-24MC0O+kBUe3TrwXUb+7QZt8tQHvWVIT8F9B6Ih+4k8=";
-    installer = "Mathematica_13.3.0_LINUX.sh";
-  }
-  {
-    version = "13.3.0";
-    lang = "en";
-    language = "English";
-    sha256 = "sha256-91bw7+4ht+7g+eF32BNYf77yEQWyuPffisj4kB63pcI=";
-    installer = "Mathematica_13.3.0_BNDL_LINUX.sh";
-  }
-  {
-    version = "13.2.1";
-    lang = "en";
-    language = "English";
-    sha256 = "sha256-GA2k+jvE4mTJsIbMHce5c516h/glHLnXdthEfnNmk0w=";
-    installer = "Mathematica_13.2.1_LINUX.sh";
-  }
-  {
-    version = "13.2.1";
-    lang = "en";
-    language = "English";
-    sha256 = "sha256-ZvgG2W/gjQIo4hyXHsGta5FyTslrz/ltOe/ZK/U2Sx8=";
-    installer = "Mathematica_13.2.1_BNDL_LINUX.sh";
-  }
-  {
-    version = "13.2.0";
-    lang = "en";
-    language = "English";
-    sha256 = "sha256-T9XOXA6jpgN6bcO/do9sw1L73ABtyxuZCLzftv4Cl6o=";
-    installer = "Mathematica_13.2.0_LINUX.sh";
-  }
-  {
-    version = "13.2.0";
-    lang = "en";
-    language = "English";
-    sha256 = "sha256-YRUvl2H9SwpwDZx04ugd7ZnK5G+t88bzAObXsGGVhk0=";
-    installer = "Mathematica_13.2.0_BNDL_LINUX.sh";
-  }
-  {
-    version = "13.1.0";
-    lang = "en";
-    language = "English";
-    sha256 = "sha256-GZyUYslx/M4aFI3Pj9Osw3/w79/Jp/4T3mRE277pNuM=";
-    installer = "Mathematica_13.1.0_LINUX.sh";
-  }
-  {
-    version = "13.1.0";
-    lang = "en";
-    language = "English";
-    sha256 = "sha256-LIpGAJ3uTkZgjc0YykwusyyHQKlCnTvrZGStFfSOz60=";
-    installer = "Mathematica_13.1.0_BNDL_LINUX.sh";
-  }
-  {
-    version = "13.0.1";
-    lang = "en";
-    language = "English";
-    sha256 = "sha256-NnKpIMG0rxr9SAcz9tZ2Zbr4JYdX3+WabtbXRAzybbo=";
-    installer = "Mathematica_13.0.1_BNDL_LINUX.sh";
-  }
-  {
-    version = "13.0.0";
-    lang = "en";
-    language = "English";
-    sha256 = "sha256-FbutOaWZUDEyXR0Xj2OwDnFwbT7JAB66bRaB+8mR0+E=";
-    installer = "Mathematica_13.0.0_BNDL_LINUX.sh";
-  }
-  {
-    version = "12.3.1";
-    lang = "en";
-    language = "English";
-    sha256 = "sha256-UbnKsS/ZGwCep61JaKLIpZ6U3FXS5swdcSrNW6LE1Qk=";
-    installer = "Mathematica_12.3.1_LINUX.sh";
-  }
-  {
-    version = "12.3.0";
-    lang = "en";
-    language = "English";
-    sha256 = "sha256-BF3wRfbnlt7Vn2TrLg8ZSayI3LodW24F+1PqCkrtchU=";
-    installer = "Mathematica_12.3.0_LINUX.sh";
-  }
-  {
-    version = "12.2.0";
-    lang = "en";
-    language = "English";
-    sha256 = "sha256-O2Z2ogPGrbfpxBilSEsDeXQoe1vgnGTn3+p03cDkANc=";
-    installer = "Mathematica_12.2.0_LINUX.sh";
-  }
-  {
-    version = "12.1.1";
-    lang = "en";
-    language = "English";
-    sha256 = "sha256-rUe4hr5KmGTXD1I/eSYVoFHU68mH2aD2VLZFtOtDswo=";
-    installer = "Mathematica_12.1.1_LINUX.sh";
-  }
-  {
-    version = "12.1.0";
-    lang = "en";
-    language = "English";
-    sha256 = "sha256-56P1KKOTJkQj+K9wppAsnYpej/YB3VUNL7DPLYGgqZY=";
-    installer = "Mathematica_12.1.0_LINUX.sh";
-  }
-  {
-    version = "12.0.0";
-    lang = "en";
-    language = "English";
-    sha256 = "sha256-uftx4a/MHXLCABlv+kNFEtII+ikg4geHhDP1BOWK6dc=";
-    installer = "Mathematica_12.0.0_LINUX.sh";
-  }
-];
-
-in
-
-lib.flip map versions ({ version, lang, language, sha256, installer }: {
-  inherit version lang;
-  src = requireFile {
-    name = installer;
-    message = ''
-      This nix expression requires that ${installer} is
-      already part of the store. Find the file on your Mathematica CD
-      and add it to the nix store with nix-store --add-fixed sha256 <FILE>.
-    '';
-    inherit sha256;
-  };
-})
diff --git a/pkgs/applications/science/math/wolfram/default.nix b/pkgs/applications/science/math/wolfram/default.nix
new file mode 100644
index 000000000000..34a4cf404baa
--- /dev/null
+++ b/pkgs/applications/science/math/wolfram/default.nix
@@ -0,0 +1,86 @@
+{ callPackage
+, config
+, lib
+, cudaPackages
+, cudaSupport ? config.cudaSupport
+, lang ? "en"
+, webdoc ? false
+, version ? null
+/*
+If you wish to completely override the src, use:
+my_mathematica = mathematica.override {
+  source = pkgs.requireFile {
+    name = "Mathematica_XX.X.X_BNDL_LINUX.sh";
+    # Get this hash via a command similar to this:
+    # nix-store --query --hash \
+    # $(nix store add-path Mathematica_XX.X.X_BNDL_LINUX.sh --name 'Mathematica_XX.X.X_BNDL_LINUX.sh')
+    sha256 = "0000000000000000000000000000000000000000000000000000";
+    message = ''
+      Your override for Mathematica includes a different src for the installer,
+      and it is missing.
+    '';
+    hashMode = "recursive";
+  };
+}
+*/
+, source ? null
+}:
+
+let versions = callPackage ./versions.nix { };
+
+    matching-versions =
+      lib.sort (v1: v2: lib.versionAtLeast v1.version v2.version) (lib.filter
+        (v: v.lang == lang
+            && (version == null || isMatching v.version version)
+            && matchesDoc v)
+        versions);
+
+    found-version =
+      if matching-versions == []
+      then throw ("No registered Mathematica version found to match"
+                  + " version=${toString version} and language=${lang},"
+                  + " ${if webdoc
+                        then "using web documentation"
+                        else "and with local documentation"}")
+      else lib.head matching-versions;
+
+    isMatching = v1: v2:
+      let as      = lib.splitVersion v1;
+          bs      = lib.splitVersion v2;
+          n       = lib.min (lib.length as) (lib.length bs);
+          sublist = l: lib.sublist 0 n l;
+      in lib.compareLists lib.compare (sublist as) (sublist bs) == 0;
+
+    matchesDoc = v:
+      builtins.match (if webdoc
+                      then ".*[0-9]_LIN(UX)?.sh"
+                      else ".*_B[Nn][Dd][Ll].sh") v.src.name != null;
+
+in
+
+callPackage ./generic.nix {
+
+  inherit cudaSupport cudaPackages;
+
+  inherit (found-version) version lang;
+
+  src = if source == null then found-version.src else source;
+
+  name = let
+    basename = if lib.versionAtLeast found-version.version "14.1.0"
+               then "wolfram"
+               else "mathematica";
+  in (basename
+      + lib.optionalString cudaSupport "-cuda"
+      + "-${found-version.version}"
+      + lib.optionalString (lang != "en") "-${lang}");
+
+  meta = with lib; {
+    description = "Wolfram Mathematica computational software system";
+    homepage = "http://www.wolfram.com/mathematica/";
+    license = licenses.unfree;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ herberteuler rafaelrc chewblacka ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/applications/science/math/wolfram/generic.nix b/pkgs/applications/science/math/wolfram/generic.nix
new file mode 100644
index 000000000000..6bf899230812
--- /dev/null
+++ b/pkgs/applications/science/math/wolfram/generic.nix
@@ -0,0 +1,212 @@
+{ addDriverRunpath
+, autoPatchelfHook
+, lib
+, makeWrapper
+, requireFile
+, runCommand
+, stdenv
+, symlinkJoin
+# arguments from default.nix
+, lang
+, meta
+, name
+, src
+, version
+# dependencies
+, alsa-lib
+, cudaPackages
+, cups
+, dbus
+, flite
+, fontconfig
+, freetype
+, gcc-unwrapped
+, glib
+, gmpxx
+, keyutils
+, libGL
+, libGLU
+, libpcap
+, libtins
+, libuuid
+, libxkbcommon
+, libxml2
+, llvmPackages_12
+, matio
+, mpfr
+, ncurses
+, opencv4
+, openjdk11
+, openssl
+, pciutils
+, tre
+, unixODBC
+, xcbutilimage
+, xcbutilkeysyms
+, xkeyboard_config
+, xorg
+, zlib
+# options
+, cudaSupport
+}:
+
+let cudaEnv = symlinkJoin {
+      name = "mathematica-cuda-env";
+      paths = with cudaPackages; [
+        cuda_cudart cuda_nvcc libcublas libcufft libcurand libcusparse
+      ];
+      postBuild = ''
+        if [ ! -e $out/lib/libcuda.so ]; then
+            ln -s ${addDriverRunpath.driverLink}/lib/libcuda.so $out/lib
+        fi
+        ln -s lib $out/lib64
+      '';
+    };
+
+in stdenv.mkDerivation {
+  inherit meta name src version;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+  ] ++ lib.optional cudaSupport addDriverRunpath;
+
+  buildInputs = [
+    alsa-lib
+    cups.lib
+    dbus
+    flite
+    fontconfig
+    freetype
+    glib
+    gmpxx
+    keyutils.lib
+    libGL
+    libGLU
+    libpcap
+    libtins
+    libuuid
+    libxkbcommon
+    libxml2
+    llvmPackages_12.libllvm.lib
+    matio
+    mpfr
+    ncurses
+    opencv4
+    openjdk11
+    openssl
+    pciutils
+    tre
+    unixODBC
+    xcbutilimage
+    xcbutilkeysyms
+    xkeyboard_config
+  ] ++ (with xorg; [
+    libICE
+    libSM
+    libX11
+    libXScrnSaver
+    libXcomposite
+    libXcursor
+    libXdamage
+    libXext
+    libXfixes
+    libXi
+    libXinerama
+    libXmu
+    libXrandr
+    libXrender
+    libXtst
+    libxcb
+  ]) ++ lib.optional cudaSupport cudaEnv;
+
+  wrapProgramFlags = [
+    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
+      dbus
+      gcc-unwrapped.lib
+      zlib
+    ]}"
+    "--prefix PATH : ${lib.makeBinPath [ stdenv.cc ]}"
+    # Fix libQt errors - #96490
+    "--set USE_WOLFRAM_LD_LIBRARY_PATH 1"
+    # Fix xkeyboard config path for Qt
+    "--set QT_XKB_CONFIG_ROOT ${xkeyboard_config}/share/X11/xkb"
+    # if wayland isn't supported we fail over to xcb
+    # see https://github.com/qt/qtbase/blob/35d0f012ee9b95e8cf3563a41d710ff3c023d841/src/gui/kernel/qguiapplication.cpp#L1218
+    "--set QT_QPA_PLATFORM wayland;xcb"
+  ] ++ lib.optionals cudaSupport [
+    "--set CUDA_PATH ${cudaEnv}"
+    "--set NVIDIA_DRIVER_LIBRARY_PATH ${addDriverRunpath.driverLink}/lib/libnvidia-tls.so"
+    "--set CUDA_LIBRARY_PATH ${addDriverRunpath.driverLink}/lib/libcuda.so"
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    # Find offset from file
+    offset=$(${stdenv.shell} -c "$(grep -axm1 -e 'offset=.*' $src); echo \$offset" $src)
+    tail -c +$(($offset + 1)) $src | tar -xf -
+
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cd "$TMPDIR/Unix/Installer"
+
+    mkdir -p "$out/lib/udev/rules.d"
+
+    # Set name of installer file
+    if [ -f "MathInstaller" ]; then
+      INSTALLER="MathInstaller"
+    else
+      INSTALLER="WolframInstaller"
+    fi
+    # Patch Installer's shebangs and udev rules dir
+    patchShebangs $INSTALLER
+    substituteInPlace $INSTALLER \
+      --replace /etc/udev/rules.d $out/lib/udev/rules.d
+
+    # Remove PATH restriction, root and avahi daemon checks, and hostname call
+    sed -i '
+      s/^\s*PATH=/# &/
+      s/isRoot="false"/# &/
+      s/^\s*checkAvahiDaemon$/:/
+      s/^\s*installBundledInstall$/:/
+      s/`hostname`/""/
+    ' $INSTALLER
+
+    # NOTE: some files placed under HOME may be useful
+    XDG_DATA_HOME="$out/share" HOME="$TMPDIR/home" vernierLink=y \
+      ./$INSTALLER -execdir="$out/bin" -targetdir="$out/libexec/Mathematica" -auto -verbose -createdir=y
+
+    # Check if Installer produced any errors
+    errLog="$out/libexec/Mathematica/InstallErrors"
+    if [ -f "$errLog" ]; then
+      echo "Installation errors:"
+      cat "$errLog"
+      return 1
+    fi
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    for bin in $out/libexec/Mathematica/Executables/*; do
+      wrapProgram "$bin" ''${wrapProgramFlags[@]}
+    done
+  '';
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  # This is primarily an IO bound build; there's little benefit to building remotely
+  preferLocalBuild = true;
+
+  # All binaries are already stripped
+  dontStrip = true;
+
+  # NOTE: Some deps are still not found; ignore for now
+  autoPatchelfIgnoreMissingDeps = true;
+}
diff --git a/pkgs/applications/science/math/wolfram/versions.nix b/pkgs/applications/science/math/wolfram/versions.nix
new file mode 100644
index 000000000000..a88aca6f12a8
--- /dev/null
+++ b/pkgs/applications/science/math/wolfram/versions.nix
@@ -0,0 +1,179 @@
+{ lib, requireFile }:
+
+/*
+ * To calculate the hash of an installer, use a command like this:
+ *
+ *   nix --extra-experimental-features nix-command hash file <installer-file>
+ */
+
+let versions = [
+  {
+    version = "14.1.0";
+    lang = "en";
+    language = "English";
+    sha256 = "sha256-PCpjwqA6NC+iwvYxddYBlmF5+vl76r+MoIYAL91WFns=";
+    installer = "Wolfram_14.1.0_LIN.sh";
+  }
+  {
+    version = "14.1.0";
+    lang = "en";
+    language = "English";
+    sha256 = "sha256-pnu60Pv3xo3+MAkDLiU3yTPVbbQ00diV45vSVL8B310=";
+    installer = "Wolfram_14.1.0_LIN_Bndl.sh";
+  }
+  {
+    version = "14.0.0";
+    lang = "en";
+    language = "English";
+    sha256 = "sha256-NzMhGQZq6o6V4UdtJxUH/yyP2s7wjTR86SRA7lW7JfI=";
+    installer = "Mathematica_14.0.0_LINUX.sh";
+  }
+  {
+    version = "14.0.0";
+    lang = "en";
+    language = "English";
+    sha256 = "sha256-UrcBEg6G6nbVX++X0z0oG5JjieXL0AquAqtjzY5EBn4=";
+    installer = "Mathematica_14.0.0_BNDL_LINUX.sh";
+  }
+  {
+    version = "13.3.1";
+    lang = "en";
+    language = "English";
+    sha256 = "sha256-0+mYVGiF4Qn3eiLIoINSHVIqT8GtlBPFRYIOF+nHyQo=";
+    installer = "Mathematica_13.3.1_LINUX.sh";
+  }
+  {
+    version = "13.3.1";
+    lang = "en";
+    language = "English";
+    sha256 = "sha256-03R4s05fmTcZnlZIMSI6xlLER58MIoccoCr27F8BXOk=";
+    installer = "Mathematica_13.3.1_BNDL_LINUX.sh";
+  }
+  {
+    version = "13.3.0";
+    lang = "en";
+    language = "English";
+    sha256 = "sha256-24MC0O+kBUe3TrwXUb+7QZt8tQHvWVIT8F9B6Ih+4k8=";
+    installer = "Mathematica_13.3.0_LINUX.sh";
+  }
+  {
+    version = "13.3.0";
+    lang = "en";
+    language = "English";
+    sha256 = "sha256-91bw7+4ht+7g+eF32BNYf77yEQWyuPffisj4kB63pcI=";
+    installer = "Mathematica_13.3.0_BNDL_LINUX.sh";
+  }
+  {
+    version = "13.2.1";
+    lang = "en";
+    language = "English";
+    sha256 = "sha256-GA2k+jvE4mTJsIbMHce5c516h/glHLnXdthEfnNmk0w=";
+    installer = "Mathematica_13.2.1_LINUX.sh";
+  }
+  {
+    version = "13.2.1";
+    lang = "en";
+    language = "English";
+    sha256 = "sha256-ZvgG2W/gjQIo4hyXHsGta5FyTslrz/ltOe/ZK/U2Sx8=";
+    installer = "Mathematica_13.2.1_BNDL_LINUX.sh";
+  }
+  {
+    version = "13.2.0";
+    lang = "en";
+    language = "English";
+    sha256 = "sha256-T9XOXA6jpgN6bcO/do9sw1L73ABtyxuZCLzftv4Cl6o=";
+    installer = "Mathematica_13.2.0_LINUX.sh";
+  }
+  {
+    version = "13.2.0";
+    lang = "en";
+    language = "English";
+    sha256 = "sha256-YRUvl2H9SwpwDZx04ugd7ZnK5G+t88bzAObXsGGVhk0=";
+    installer = "Mathematica_13.2.0_BNDL_LINUX.sh";
+  }
+  {
+    version = "13.1.0";
+    lang = "en";
+    language = "English";
+    sha256 = "sha256-GZyUYslx/M4aFI3Pj9Osw3/w79/Jp/4T3mRE277pNuM=";
+    installer = "Mathematica_13.1.0_LINUX.sh";
+  }
+  {
+    version = "13.1.0";
+    lang = "en";
+    language = "English";
+    sha256 = "sha256-LIpGAJ3uTkZgjc0YykwusyyHQKlCnTvrZGStFfSOz60=";
+    installer = "Mathematica_13.1.0_BNDL_LINUX.sh";
+  }
+  {
+    version = "13.0.1";
+    lang = "en";
+    language = "English";
+    sha256 = "sha256-NnKpIMG0rxr9SAcz9tZ2Zbr4JYdX3+WabtbXRAzybbo=";
+    installer = "Mathematica_13.0.1_BNDL_LINUX.sh";
+  }
+  {
+    version = "13.0.0";
+    lang = "en";
+    language = "English";
+    sha256 = "sha256-FbutOaWZUDEyXR0Xj2OwDnFwbT7JAB66bRaB+8mR0+E=";
+    installer = "Mathematica_13.0.0_BNDL_LINUX.sh";
+  }
+  {
+    version = "12.3.1";
+    lang = "en";
+    language = "English";
+    sha256 = "sha256-UbnKsS/ZGwCep61JaKLIpZ6U3FXS5swdcSrNW6LE1Qk=";
+    installer = "Mathematica_12.3.1_LINUX.sh";
+  }
+  {
+    version = "12.3.0";
+    lang = "en";
+    language = "English";
+    sha256 = "sha256-BF3wRfbnlt7Vn2TrLg8ZSayI3LodW24F+1PqCkrtchU=";
+    installer = "Mathematica_12.3.0_LINUX.sh";
+  }
+  {
+    version = "12.2.0";
+    lang = "en";
+    language = "English";
+    sha256 = "sha256-O2Z2ogPGrbfpxBilSEsDeXQoe1vgnGTn3+p03cDkANc=";
+    installer = "Mathematica_12.2.0_LINUX.sh";
+  }
+  {
+    version = "12.1.1";
+    lang = "en";
+    language = "English";
+    sha256 = "sha256-rUe4hr5KmGTXD1I/eSYVoFHU68mH2aD2VLZFtOtDswo=";
+    installer = "Mathematica_12.1.1_LINUX.sh";
+  }
+  {
+    version = "12.1.0";
+    lang = "en";
+    language = "English";
+    sha256 = "sha256-56P1KKOTJkQj+K9wppAsnYpej/YB3VUNL7DPLYGgqZY=";
+    installer = "Mathematica_12.1.0_LINUX.sh";
+  }
+  {
+    version = "12.0.0";
+    lang = "en";
+    language = "English";
+    sha256 = "sha256-uftx4a/MHXLCABlv+kNFEtII+ikg4geHhDP1BOWK6dc=";
+    installer = "Mathematica_12.0.0_LINUX.sh";
+  }
+];
+
+in
+
+lib.flip map versions ({ version, lang, language, sha256, installer }: {
+  inherit version lang;
+  src = requireFile {
+    name = installer;
+    message = ''
+      This nix expression requires that ${installer} is
+      already part of the store. Find the file on your Mathematica CD
+      and add it to the nix store with nix-store --add-fixed sha256 <FILE>.
+    '';
+    inherit sha256;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 489fe0a38e1a..81b66a516625 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36183,17 +36183,37 @@ with pkgs;
 
   clmagma = callPackage ../development/libraries/science/math/clmagma { };
 
-  mathematica = callPackage ../applications/science/math/mathematica { };
+  mathematica = callPackage ../applications/science/math/wolfram {
+    version = "14.0.0";
+  };
+
+  mathematica-webdoc = callPackage ../applications/science/math/wolfram {
+    version = "14.0.0";
+    webdoc = true;
+  };
+
+  mathematica-cuda = callPackage ../applications/science/math/wolfram {
+    version = "14.0.0";
+    cudaSupport = true;
+  };
+
+  mathematica-webdoc-cuda = callPackage ../applications/science/math/wolfram {
+    version = "14.0.0";
+    webdoc = true;
+    cudaSupport = true;
+  };
+
+  wolfram = callPackage ../applications/science/math/wolfram { };
 
-  mathematica-webdoc = callPackage ../applications/science/math/mathematica {
+  wolfram-webdoc = callPackage ../applications/science/math/wolfram {
     webdoc = true;
   };
 
-  mathematica-cuda = callPackage ../applications/science/math/mathematica {
+  wolfram-cuda = callPackage ../applications/science/math/wolfram {
     cudaSupport = true;
   };
 
-  mathematica-webdoc-cuda = callPackage ../applications/science/math/mathematica {
+  wolfram-webdoc-cuda = callPackage ../applications/science/math/wolfram {
     webdoc = true;
     cudaSupport = true;
   };
