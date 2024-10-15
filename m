From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fuse-t: init at 1.0.42
Date: Tue, 15 Oct 2024 15:01:38 +0000
Message-ID: <348804.patch.bd7f9aeb1299@nixpkgs.nixlore.dev>
In-Reply-To: <348804@nixpkgs.nixlore.dev>
References: <348804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348804/commits/bd7f9aeb129924552b32088a122ac457de727d0e
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fuse-t/fuse-t.pc.in           |  10 +
 .../fu/fuse-t/no-universal-binaries.patch     |  20 ++
 pkgs/by-name/fu/fuse-t/package.nix            | 185 ++++++++++++++++++
 pkgs/by-name/fu/fuse-t/use-correct-path.patch |  13 ++
 pkgs/top-level/all-packages.nix               |   4 +
 5 files changed, 232 insertions(+)
 create mode 100644 pkgs/by-name/fu/fuse-t/fuse-t.pc.in
 create mode 100644 pkgs/by-name/fu/fuse-t/no-universal-binaries.patch
 create mode 100644 pkgs/by-name/fu/fuse-t/package.nix
 create mode 100644 pkgs/by-name/fu/fuse-t/use-correct-path.patch

diff --git a/pkgs/by-name/fu/fuse-t/fuse-t.pc.in b/pkgs/by-name/fu/fuse-t/fuse-t.pc.in
new file mode 100644
index 000000000000..fbb47659f835
--- /dev/null
+++ b/pkgs/by-name/fu/fuse-t/fuse-t.pc.in
@@ -0,0 +1,10 @@
+prefix=@out@
+exec_prefix=${prefix}
+libdir=${prefix}/lib
+includedir=${prefix}/include/fuse
+
+Name: fuse-t
+Description: Userspace FUSE implementation for macOS
+Version: @version@
+Libs:  -L${libdir} -Wl,-rpath,${libdir} -lfuse-t
+Cflags: -I${includedir} -D_FILE_OFFSET_BITS=64
diff --git a/pkgs/by-name/fu/fuse-t/no-universal-binaries.patch b/pkgs/by-name/fu/fuse-t/no-universal-binaries.patch
new file mode 100644
index 000000000000..6f1080b830fb
--- /dev/null
+++ b/pkgs/by-name/fu/fuse-t/no-universal-binaries.patch
@@ -0,0 +1,20 @@
+diff --git a/example/CMakeLists.txt b/example/CMakeLists.txt
+index e1184cb..9989d0b 100644
+--- a/example/CMakeLists.txt
++++ b/example/CMakeLists.txt
+@@ -1,5 +1,3 @@
+-set(CMAKE_OSX_ARCHITECTURES arm64;x86_64)
+-
+ add_executable (hello hello.c)
+ add_executable (hello_ll hello_ll.c)
+ add_executable (cusexmp cusexmp.c)
+diff --git a/lib/CMakeLists.txt b/lib/CMakeLists.txt
+index db6f2ac..70592cd 100644
+--- a/lib/CMakeLists.txt
++++ b/lib/CMakeLists.txt
+@@ -1,5 +1,3 @@
+-set(CMAKE_OSX_ARCHITECTURES arm64;x86_64)
+-
+ set(SRC
+     buffer.c
+     fuse_darwin.c
diff --git a/pkgs/by-name/fu/fuse-t/package.nix b/pkgs/by-name/fu/fuse-t/package.nix
new file mode 100644
index 000000000000..85b5136217ed
--- /dev/null
+++ b/pkgs/by-name/fu/fuse-t/package.nix
@@ -0,0 +1,185 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libarchive,
+  p7zip,
+  libtapi,
+  fetchFromGitHub,
+  cmake,
+  libiconv,
+  DiskArbitration,
+}:
+
+let
+  version = "1.0.42";
+
+  # This can be used instead of fuse-t however downstream programs
+  # will need to be run with the environment variable `FUSE_NFSSRV_PATH`
+  # set to `<fuse-t.binaryDistribution>/bin/go-nfsv4`
+  binaryDistribution = stdenv.mkDerivation {
+    pname = "fuse-t-binary-dist";
+    inherit version;
+
+    src = fetchurl {
+      url = "https://github.com/macos-fuse-t/fuse-t/releases/download/${version}/fuse-t-macos-installer-${version}.pkg";
+      hash = "sha256-pYrQT05hGDcTPYXebTftvd3xGS8ozGTCa47FvWVZQ68=";
+    };
+
+    nativeBuildInputs = [
+      libarchive
+      p7zip
+      libtapi
+    ];
+    propagatedBuildInputs = [ DiskArbitration ];
+
+    unpackPhase = ''
+      7z x $src
+      bsdtar -xf Payload~
+    '';
+
+    buildPhase = ''
+      fuseDir="Library/Application Support/fuse-t"
+      sed -i "s|^prefix=.*|prefix=$out|" "$fuseDir/pkgconfig/fuse-t.pc"
+      sed -i "s|^\(Cflags: .*\)|\1 -D_FILE_OFFSET_BITS=64|" "$fuseDir/pkgconfig/fuse-t.pc"
+      ln -s libfuse-t-${version}.a "$fuseDir/lib/libfuse-t.a"
+      ln -s libfuse-t-${version}.dylib "$fuseDir/lib/libfuse-t.dylib"
+      rm "$fuseDir/uninstall.sh"
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/lib
+      mv "$fuseDir/bin" $out
+      mv "$fuseDir/include" $out
+      mv "$fuseDir/lib" $out
+      mv "$fuseDir/pkgconfig" $out/lib
+      mv Library $out/Library
+      runHook postInstall
+    '';
+
+    meta = {
+      description = "FUSE-T is a kext-less implementation of FUSE for macOS that uses NFS v4 local server instead of a kernel extension.";
+      homepage = "https://www.fuse-t.org/";
+      # free for non-commercial use, see: https://github.com/macos-fuse-t/fuse-t/blob/main/License.txt
+      license = [ lib.licenses.unfreeRedistributable ];
+      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+      platforms = lib.platforms.darwin;
+    };
+  };
+
+  stubs = stdenv.mkDerivation {
+    pname = "fuse-t-stubs";
+    inherit version;
+
+    src = fetchFromGitHub {
+      owner = "macos-fuse-t";
+      repo = "libfuse";
+      rev = "da72c8b60eb929d86c4594fc1792ae49865cd659";
+      hash = "sha256-++edBetY+Xfvp5X4i+mL+FJgJXeV43toDRRKhLHlMhw=";
+    };
+
+    patches = [
+      ./no-universal-binaries.patch
+      ./use-correct-path.patch
+    ];
+
+    postPatch = ''
+      substituteAllInPlace lib/fuse_darwin_private.h
+    '';
+
+    nativeBuildInputs = [
+      cmake
+      libtapi
+    ];
+
+    # TODO: remove `.out` after https://github.com/NixOS/nixpkgs/pull/346043 is merged to `master`
+    buildInputs = [
+      libiconv.out
+      DiskArbitration
+    ];
+
+    propagatedBuildInputs = [ DiskArbitration ];
+
+    # Removes a lot of warning spam
+    # `warning: 'pthread_setugid_np' is deprecated: Use of per-thread security contexts is error-prone and discouraged.`
+    env.NIX_CFLAGS_COMPILE = "-Wno-deprecated-declarations";
+
+    postBuild = ''
+      mkdir -p lib/pkgconfig
+      tapi stubify --filetype=tbd-v2 lib/libfuse-t.dylib -o lib/libfuse-t.tbd
+      substituteAll ${./fuse-t.pc.in} lib/pkgconfig/fuse-t.pc
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      frameworkDir=$out/Library/Frameworks/fuse_t.framework
+      frameworkADir=$frameworkDir/Versions/A
+      mkdir -p $out/lib/pkgconfig $out/include/fuse $frameworkADir/Headers $frameworkADir/PrivateHeaders
+      cp lib/libfuse-t.a lib/libfuse-t.dylib lib/libfuse-t.tbd $out/lib
+      cp lib/pkgconfig/fuse-t.pc $out/lib/pkgconfig
+      cd ..
+      cp include/fuse* $out/include/fuse
+      cp include/fuse* $frameworkADir/Headers
+      cp include/fuse* $frameworkADir/PrivateHeaders
+      ln -s A $out/Library/Frameworks/fuse_t.framework/Versions/Current
+      ln -s Versions/Current/Headers $frameworkDir
+      ln -s Versions/Current/PrivateHeaders $frameworkDir
+      cp include/config.h include/cuse_*.h lib/fuse_*.h $frameworkADir/PrivateHeaders
+      cp include/cuse_*.h $frameworkADir/PrivateHeaders
+      cp lib/fuse_*.h $frameworkADir/PrivateHeaders
+      runHook postInstall
+    '';
+
+    doCheck = false;
+
+    meta = with lib; {
+      description = "Library that allows filesystems to be implemented in user space";
+      longDescription = ''
+        FUSE (Filesystem in Userspace) is an interface for userspace programs to
+        export a filesystem to the Linux kernel. The FUSE project consists of two
+        components: The fuse kernel module (maintained in the regular kernel
+        repositories) and the libfuse userspace library (this package). libfuse
+        provides the reference implementation for communicating with the FUSE
+        kernel module.
+      '';
+      homepage = "https://github.com/macos-fuse-t/libfuse";
+      platforms = platforms.darwin;
+      license = licenses.lgpl21Only;
+    };
+  };
+in
+stubs.overrideAttrs {
+  pname = "fuse-t";
+
+  postInstall = ''
+    cp -RHnv ${binaryDistribution}/. $out
+    rm $out/lib/libfuse-t-${version}.a $out/lib/libfuse-t-${version}.dylib
+  '';
+
+  passthru = {
+    inherit binaryDistribution stubs;
+  };
+
+  meta = {
+    description = "FUSE-T is a kext-less implementation of FUSE for macOS that uses NFS v4 local server instead of a kernel extension.";
+    homepage = "https://www.fuse-t.org/";
+    license = [
+      # libfuse/stubs
+      lib.licenses.lgpl21Only
+
+      # NFS server
+      # free for non-commercial use, see: https://github.com/macos-fuse-t/fuse-t/blob/main/License.txt
+      lib.licenses.unfreeRedistributable
+    ];
+    sourceProvenance = [
+      # libfuse/stubs
+      lib.sourceTypes.fromSource
+
+      # NFS server
+      lib.sourceTypes.binaryNativeCode
+    ];
+    maintainers = [ lib.maintainers.Enzime ];
+    platforms = lib.platforms.darwin;
+  };
+}
diff --git a/pkgs/by-name/fu/fuse-t/use-correct-path.patch b/pkgs/by-name/fu/fuse-t/use-correct-path.patch
new file mode 100644
index 000000000000..cbd025fce9af
--- /dev/null
+++ b/pkgs/by-name/fu/fuse-t/use-correct-path.patch
@@ -0,0 +1,13 @@
+diff --git a/lib/fuse_darwin_private.h b/lib/fuse_darwin_private.h
+index 4d4cc68..840b06f 100644
+--- a/lib/fuse_darwin_private.h
++++ b/lib/fuse_darwin_private.h
+@@ -38,7 +38,7 @@ extern "C" {
+ #endif
+ 
+ #ifndef FUSE_NFSSRV_PROG
+-#  define FUSE_NFSSRV_PROG "/usr/local/bin/go-nfsv4"
++#  define FUSE_NFSSRV_PROG "@out@/bin/go-nfsv4"
+ #endif
+ 
+ #ifndef OSXFUSE_VOLUME_ICON
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2bf494982ab4..696735008006 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25661,6 +25661,10 @@ with pkgs;
   fuse3 = fusePackages.fuse_3;
   fuse-common = hiPrio fusePackages.fuse_3.common;
 
+  fuse-t = callPackage ../by-name/fu/fuse-t/package.nix {
+    inherit (darwin.apple_sdk.frameworks) DiskArbitration;
+  };
+
   fxload = callPackage ../os-specific/linux/fxload { };
 
   gfxtablet = callPackage ../os-specific/linux/gfxtablet { };
