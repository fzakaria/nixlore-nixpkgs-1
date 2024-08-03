From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] freshBootstrapTools: unify glibc and musl into the same directory
Date: Sat, 03 Aug 2024 00:43:01 +0000
Message-ID: <331878.patch.052ecdbfaebc@nixpkgs.nixlore.dev>
In-Reply-To: <331878@nixpkgs.nixlore.dev>
References: <331878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331878/commits/052ecdbfaebcaf63dcad2b43c7b97991906a01bb
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI required that I `nixfmt` them at the same time.
---
 .../linux/bootstrap-tools-musl/default.nix    | 19 -----
 .../scripts/unpack-bootstrap-tools.sh         | 64 ---------------
 pkgs/stdenv/linux/bootstrap-tools/default.nix | 24 ------
 pkgs/stdenv/linux/bootstrap-tools/glibc.nix   | 35 +++++++++
 .../glibc/unpack-bootstrap-tools.sh           | 77 +++++++++++++++++++
 pkgs/stdenv/linux/bootstrap-tools/musl.nix    | 34 ++++++++
 .../musl/unpack-bootstrap-tools.sh            | 64 +++++++++++++++
 .../scripts/unpack-bootstrap-tools.sh         | 77 -------------------
 pkgs/stdenv/linux/default.nix                 |  2 +-
 pkgs/stdenv/linux/make-bootstrap-tools.nix    |  4 +-
 10 files changed, 213 insertions(+), 187 deletions(-)
 delete mode 100644 pkgs/stdenv/linux/bootstrap-tools-musl/default.nix
 delete mode 100644 pkgs/stdenv/linux/bootstrap-tools-musl/scripts/unpack-bootstrap-tools.sh
 delete mode 100644 pkgs/stdenv/linux/bootstrap-tools/default.nix
 create mode 100644 pkgs/stdenv/linux/bootstrap-tools/glibc.nix
 create mode 100644 pkgs/stdenv/linux/bootstrap-tools/glibc/unpack-bootstrap-tools.sh
 create mode 100644 pkgs/stdenv/linux/bootstrap-tools/musl.nix
 create mode 100644 pkgs/stdenv/linux/bootstrap-tools/musl/unpack-bootstrap-tools.sh
 delete mode 100644 pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh

diff --git a/pkgs/stdenv/linux/bootstrap-tools-musl/default.nix b/pkgs/stdenv/linux/bootstrap-tools-musl/default.nix
deleted file mode 100644
index 6d2490acfa47..000000000000
--- a/pkgs/stdenv/linux/bootstrap-tools-musl/default.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ system, bootstrapFiles, extraAttrs }:
-
-derivation ({
-  name = "bootstrap-tools";
-
-  builder = bootstrapFiles.busybox;
-
-  args = [ "ash" "-e" ./scripts/unpack-bootstrap-tools.sh ];
-
-  tarball = bootstrapFiles.bootstrapTools;
-
-  inherit system;
-
-  # Needed by the GCC wrapper.
-  langC = true;
-  langCC = true;
-  isGNU = true;
-  hardeningUnsupportedFlags = [ "fortify3" "zerocallusedregs" "trivialautovarinit" ];
-} // extraAttrs)
diff --git a/pkgs/stdenv/linux/bootstrap-tools-musl/scripts/unpack-bootstrap-tools.sh b/pkgs/stdenv/linux/bootstrap-tools-musl/scripts/unpack-bootstrap-tools.sh
deleted file mode 100644
index b160a748d8dc..000000000000
--- a/pkgs/stdenv/linux/bootstrap-tools-musl/scripts/unpack-bootstrap-tools.sh
+++ /dev/null
@@ -1,64 +0,0 @@
-# Unpack the bootstrap tools tarball.
-echo Unpacking the bootstrap tools...
-$builder mkdir $out
-< $tarball $builder unxz | $builder tar x -C $out
-
-# Set the ELF interpreter / RPATH in the bootstrap binaries.
-echo Patching the bootstrap tools...
-
-if test -f $out/lib/ld.so.?; then
-   # MIPS case
-   LD_BINARY=$out/lib/ld.so.?
-else
-   # i686, x86_64 and armv5tel
-   LD_BINARY=$out/lib/ld-*so.?
-fi
-
-# On x86_64, ld-linux-x86-64.so.2 barfs on patchelf'ed programs.  So
-# use a copy of patchelf.
-LD_LIBRARY_PATH=$out/lib $LD_BINARY $out/bin/cp $out/bin/patchelf .
-
-for i in $out/bin/* $out/libexec/gcc/*/*/*; do
-    if [ -L "$i" ]; then continue; fi
-    if [ -z "${i##*/liblto*}" ]; then continue; fi
-    echo patching "$i"
-    LD_LIBRARY_PATH=$out/lib $LD_BINARY \
-        ./patchelf --set-interpreter $LD_BINARY --set-rpath $out/lib --force-rpath "$i"
-done
-
-for i in $out/lib/libpcre* $out/lib/libc.so; do
-    if [ -L "$i" ]; then continue; fi
-    echo patching "$i"
-    $out/bin/patchelf --set-rpath $out/lib --force-rpath "$i"
-done
-
-export PATH=$out/bin
-
-# Fix the libc linker script.
-#cat $out/lib/libc.so | sed "s|/nix/store/e*-[^/]*/|$out/|g" > $out/lib/libc.so.tmp
-#mv $out/lib/libc.so.tmp $out/lib/libc.so
-#cat $out/lib/libpthread.so | sed "s|/nix/store/e*-[^/]*/|$out/|g" > $out/lib/libpthread.so.tmp
-#mv $out/lib/libpthread.so.tmp $out/lib/libpthread.so
-
-# Provide some additional symlinks.
-ln -s bash $out/bin/sh
-ln -s bzip2 $out/bin/bunzip2
-
-# Provide a gunzip script.
-cat > $out/bin/gunzip <<EOF
-#!$out/bin/sh
-exec $out/bin/gzip -d "\$@"
-EOF
-chmod +x $out/bin/gunzip
-
-# Provide fgrep/egrep.
-echo "#! $out/bin/sh" > $out/bin/egrep
-echo "exec $out/bin/grep -E \"\$@\"" >> $out/bin/egrep
-echo "#! $out/bin/sh" > $out/bin/fgrep
-echo "exec $out/bin/grep -F \"\$@\"" >> $out/bin/fgrep
-
-# Provide xz (actually only xz -d will work).
-echo "#! $out/bin/sh" > $out/bin/xz
-echo "exec $builder unxz \"\$@\"" >> $out/bin/xz
-
-chmod +x $out/bin/egrep $out/bin/fgrep $out/bin/xz
diff --git a/pkgs/stdenv/linux/bootstrap-tools/default.nix b/pkgs/stdenv/linux/bootstrap-tools/default.nix
deleted file mode 100644
index 4450679983ff..000000000000
--- a/pkgs/stdenv/linux/bootstrap-tools/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ system, bootstrapFiles, extraAttrs }:
-
-derivation ({
-  name = "bootstrap-tools";
-
-  builder = bootstrapFiles.busybox;
-
-  args = [ "ash" "-e" ./scripts/unpack-bootstrap-tools.sh ];
-
-  tarball = bootstrapFiles.bootstrapTools;
-
-  inherit system;
-
-  # Needed by the GCC wrapper.
-  langC = true;
-  langCC = true;
-  isGNU = true;
-  hardeningUnsupportedFlags = [
-    "fortify3"
-    "stackclashprotection"
-    "trivialautovarinit"
-    "zerocallusedregs"
-  ];
-} // extraAttrs)
diff --git a/pkgs/stdenv/linux/bootstrap-tools/glibc.nix b/pkgs/stdenv/linux/bootstrap-tools/glibc.nix
new file mode 100644
index 000000000000..68a1438e3804
--- /dev/null
+++ b/pkgs/stdenv/linux/bootstrap-tools/glibc.nix
@@ -0,0 +1,35 @@
+{
+  system,
+  bootstrapFiles,
+  extraAttrs,
+}:
+
+derivation (
+  {
+    name = "bootstrap-tools";
+
+    builder = bootstrapFiles.busybox;
+
+    args = [
+      "ash"
+      "-e"
+      ./glibc/unpack-bootstrap-tools.sh
+    ];
+
+    tarball = bootstrapFiles.bootstrapTools;
+
+    inherit system;
+
+    # Needed by the GCC wrapper.
+    langC = true;
+    langCC = true;
+    isGNU = true;
+    hardeningUnsupportedFlags = [
+      "fortify3"
+      "stackclashprotection"
+      "trivialautovarinit"
+      "zerocallusedregs"
+    ];
+  }
+  // extraAttrs
+)
diff --git a/pkgs/stdenv/linux/bootstrap-tools/glibc/unpack-bootstrap-tools.sh b/pkgs/stdenv/linux/bootstrap-tools/glibc/unpack-bootstrap-tools.sh
new file mode 100644
index 000000000000..09bf25f52153
--- /dev/null
+++ b/pkgs/stdenv/linux/bootstrap-tools/glibc/unpack-bootstrap-tools.sh
@@ -0,0 +1,77 @@
+# Unpack the bootstrap tools tarball.
+echo Unpacking the bootstrap tools...
+$builder mkdir $out
+< $tarball $builder unxz | $builder tar x -C $out
+
+# Set the ELF interpreter / RPATH in the bootstrap binaries.
+echo Patching the bootstrap tools...
+
+if test -f $out/lib/ld.so.?; then
+   # MIPS case
+   LD_BINARY=$out/lib/ld.so.?
+elif test -f $out/lib/ld64.so.?; then
+   # ppc64(le)
+   LD_BINARY=$out/lib/ld64.so.?
+else
+   # i686, x86_64 and armv5tel
+   LD_BINARY=$out/lib/ld-*so.?
+fi
+
+# path to version-specific libraries, like libstdc++.so
+LIBSTDCXX_SO_DIR=$(echo $out/lib/gcc/*/*)
+
+# Move version-specific libraries out to avoid library mix when we
+# upgrade gcc.
+# TODO(trofi): update bootstrap tarball script and tarballs to put them
+# into expected location directly.
+LD_LIBRARY_PATH=$out/lib $LD_BINARY $out/bin/mv $out/lib/libstdc++.* $LIBSTDCXX_SO_DIR/
+
+# On x86_64, ld-linux-x86-64.so.2 barfs on patchelf'ed programs.  So
+# use a copy of patchelf.
+LD_LIBRARY_PATH=$out/lib $LD_BINARY $out/bin/cp $out/bin/patchelf .
+
+# Older versions of the bootstrap-files did not compile their
+# patchelf with -static-libgcc, so we have to be very careful not to
+# run patchelf on the same copy of libgcc_s that it links against.
+LD_LIBRARY_PATH=$out/lib $LD_BINARY $out/bin/cp $out/lib/libgcc_s.so.1 .
+LD_LIBRARY_PATH=.:$out/lib:$LIBSTDCXX_SO_DIR $LD_BINARY \
+  ./patchelf --set-rpath $out/lib --force-rpath $out/lib/libgcc_s.so.1
+
+for i in $out/bin/* $out/libexec/gcc/*/*/*; do
+    if [ -L "$i" ]; then continue; fi
+    if [ -z "${i##*/liblto*}" ]; then continue; fi
+    echo patching "$i"
+    LD_LIBRARY_PATH=$out/lib:$LIBSTDCXX_SO_DIR $LD_BINARY \
+        ./patchelf --set-interpreter $LD_BINARY --set-rpath $out/lib:$LIBSTDCXX_SO_DIR --force-rpath "$i"
+done
+
+for i in $out/lib/librt-*.so $out/lib/libpcre*; do
+    if [ -L "$i" ]; then continue; fi
+    echo patching "$i"
+    $out/bin/patchelf --set-rpath $out/lib --force-rpath "$i"
+done
+
+export PATH=$out/bin
+
+# Provide some additional symlinks.
+ln -s bash $out/bin/sh
+ln -s bzip2 $out/bin/bunzip2
+
+# Provide a gunzip script.
+cat > $out/bin/gunzip <<EOF
+#!$out/bin/sh
+exec $out/bin/gzip -d "\$@"
+EOF
+chmod +x $out/bin/gunzip
+
+# Provide fgrep/egrep.
+echo "#! $out/bin/sh" > $out/bin/egrep
+echo "exec $out/bin/grep -E \"\$@\"" >> $out/bin/egrep
+echo "#! $out/bin/sh" > $out/bin/fgrep
+echo "exec $out/bin/grep -F \"\$@\"" >> $out/bin/fgrep
+
+# Provide xz (actually only xz -d will work).
+echo "#! $out/bin/sh" > $out/bin/xz
+echo "exec $builder unxz \"\$@\"" >> $out/bin/xz
+
+chmod +x $out/bin/egrep $out/bin/fgrep $out/bin/xz
diff --git a/pkgs/stdenv/linux/bootstrap-tools/musl.nix b/pkgs/stdenv/linux/bootstrap-tools/musl.nix
new file mode 100644
index 000000000000..a3fdcc320718
--- /dev/null
+++ b/pkgs/stdenv/linux/bootstrap-tools/musl.nix
@@ -0,0 +1,34 @@
+{
+  system,
+  bootstrapFiles,
+  extraAttrs,
+}:
+
+derivation (
+  {
+    name = "bootstrap-tools";
+
+    builder = bootstrapFiles.busybox;
+
+    args = [
+      "ash"
+      "-e"
+      ./musl/unpack-bootstrap-tools.sh
+    ];
+
+    tarball = bootstrapFiles.bootstrapTools;
+
+    inherit system;
+
+    # Needed by the GCC wrapper.
+    langC = true;
+    langCC = true;
+    isGNU = true;
+    hardeningUnsupportedFlags = [
+      "fortify3"
+      "zerocallusedregs"
+      "trivialautovarinit"
+    ];
+  }
+  // extraAttrs
+)
diff --git a/pkgs/stdenv/linux/bootstrap-tools/musl/unpack-bootstrap-tools.sh b/pkgs/stdenv/linux/bootstrap-tools/musl/unpack-bootstrap-tools.sh
new file mode 100644
index 000000000000..b160a748d8dc
--- /dev/null
+++ b/pkgs/stdenv/linux/bootstrap-tools/musl/unpack-bootstrap-tools.sh
@@ -0,0 +1,64 @@
+# Unpack the bootstrap tools tarball.
+echo Unpacking the bootstrap tools...
+$builder mkdir $out
+< $tarball $builder unxz | $builder tar x -C $out
+
+# Set the ELF interpreter / RPATH in the bootstrap binaries.
+echo Patching the bootstrap tools...
+
+if test -f $out/lib/ld.so.?; then
+   # MIPS case
+   LD_BINARY=$out/lib/ld.so.?
+else
+   # i686, x86_64 and armv5tel
+   LD_BINARY=$out/lib/ld-*so.?
+fi
+
+# On x86_64, ld-linux-x86-64.so.2 barfs on patchelf'ed programs.  So
+# use a copy of patchelf.
+LD_LIBRARY_PATH=$out/lib $LD_BINARY $out/bin/cp $out/bin/patchelf .
+
+for i in $out/bin/* $out/libexec/gcc/*/*/*; do
+    if [ -L "$i" ]; then continue; fi
+    if [ -z "${i##*/liblto*}" ]; then continue; fi
+    echo patching "$i"
+    LD_LIBRARY_PATH=$out/lib $LD_BINARY \
+        ./patchelf --set-interpreter $LD_BINARY --set-rpath $out/lib --force-rpath "$i"
+done
+
+for i in $out/lib/libpcre* $out/lib/libc.so; do
+    if [ -L "$i" ]; then continue; fi
+    echo patching "$i"
+    $out/bin/patchelf --set-rpath $out/lib --force-rpath "$i"
+done
+
+export PATH=$out/bin
+
+# Fix the libc linker script.
+#cat $out/lib/libc.so | sed "s|/nix/store/e*-[^/]*/|$out/|g" > $out/lib/libc.so.tmp
+#mv $out/lib/libc.so.tmp $out/lib/libc.so
+#cat $out/lib/libpthread.so | sed "s|/nix/store/e*-[^/]*/|$out/|g" > $out/lib/libpthread.so.tmp
+#mv $out/lib/libpthread.so.tmp $out/lib/libpthread.so
+
+# Provide some additional symlinks.
+ln -s bash $out/bin/sh
+ln -s bzip2 $out/bin/bunzip2
+
+# Provide a gunzip script.
+cat > $out/bin/gunzip <<EOF
+#!$out/bin/sh
+exec $out/bin/gzip -d "\$@"
+EOF
+chmod +x $out/bin/gunzip
+
+# Provide fgrep/egrep.
+echo "#! $out/bin/sh" > $out/bin/egrep
+echo "exec $out/bin/grep -E \"\$@\"" >> $out/bin/egrep
+echo "#! $out/bin/sh" > $out/bin/fgrep
+echo "exec $out/bin/grep -F \"\$@\"" >> $out/bin/fgrep
+
+# Provide xz (actually only xz -d will work).
+echo "#! $out/bin/sh" > $out/bin/xz
+echo "exec $builder unxz \"\$@\"" >> $out/bin/xz
+
+chmod +x $out/bin/egrep $out/bin/fgrep $out/bin/xz
diff --git a/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh b/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh
deleted file mode 100644
index 09bf25f52153..000000000000
--- a/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh
+++ /dev/null
@@ -1,77 +0,0 @@
-# Unpack the bootstrap tools tarball.
-echo Unpacking the bootstrap tools...
-$builder mkdir $out
-< $tarball $builder unxz | $builder tar x -C $out
-
-# Set the ELF interpreter / RPATH in the bootstrap binaries.
-echo Patching the bootstrap tools...
-
-if test -f $out/lib/ld.so.?; then
-   # MIPS case
-   LD_BINARY=$out/lib/ld.so.?
-elif test -f $out/lib/ld64.so.?; then
-   # ppc64(le)
-   LD_BINARY=$out/lib/ld64.so.?
-else
-   # i686, x86_64 and armv5tel
-   LD_BINARY=$out/lib/ld-*so.?
-fi
-
-# path to version-specific libraries, like libstdc++.so
-LIBSTDCXX_SO_DIR=$(echo $out/lib/gcc/*/*)
-
-# Move version-specific libraries out to avoid library mix when we
-# upgrade gcc.
-# TODO(trofi): update bootstrap tarball script and tarballs to put them
-# into expected location directly.
-LD_LIBRARY_PATH=$out/lib $LD_BINARY $out/bin/mv $out/lib/libstdc++.* $LIBSTDCXX_SO_DIR/
-
-# On x86_64, ld-linux-x86-64.so.2 barfs on patchelf'ed programs.  So
-# use a copy of patchelf.
-LD_LIBRARY_PATH=$out/lib $LD_BINARY $out/bin/cp $out/bin/patchelf .
-
-# Older versions of the bootstrap-files did not compile their
-# patchelf with -static-libgcc, so we have to be very careful not to
-# run patchelf on the same copy of libgcc_s that it links against.
-LD_LIBRARY_PATH=$out/lib $LD_BINARY $out/bin/cp $out/lib/libgcc_s.so.1 .
-LD_LIBRARY_PATH=.:$out/lib:$LIBSTDCXX_SO_DIR $LD_BINARY \
-  ./patchelf --set-rpath $out/lib --force-rpath $out/lib/libgcc_s.so.1
-
-for i in $out/bin/* $out/libexec/gcc/*/*/*; do
-    if [ -L "$i" ]; then continue; fi
-    if [ -z "${i##*/liblto*}" ]; then continue; fi
-    echo patching "$i"
-    LD_LIBRARY_PATH=$out/lib:$LIBSTDCXX_SO_DIR $LD_BINARY \
-        ./patchelf --set-interpreter $LD_BINARY --set-rpath $out/lib:$LIBSTDCXX_SO_DIR --force-rpath "$i"
-done
-
-for i in $out/lib/librt-*.so $out/lib/libpcre*; do
-    if [ -L "$i" ]; then continue; fi
-    echo patching "$i"
-    $out/bin/patchelf --set-rpath $out/lib --force-rpath "$i"
-done
-
-export PATH=$out/bin
-
-# Provide some additional symlinks.
-ln -s bash $out/bin/sh
-ln -s bzip2 $out/bin/bunzip2
-
-# Provide a gunzip script.
-cat > $out/bin/gunzip <<EOF
-#!$out/bin/sh
-exec $out/bin/gzip -d "\$@"
-EOF
-chmod +x $out/bin/gunzip
-
-# Provide fgrep/egrep.
-echo "#! $out/bin/sh" > $out/bin/egrep
-echo "exec $out/bin/grep -E \"\$@\"" >> $out/bin/egrep
-echo "#! $out/bin/sh" > $out/bin/fgrep
-echo "exec $out/bin/grep -F \"\$@\"" >> $out/bin/fgrep
-
-# Provide xz (actually only xz -d will work).
-echo "#! $out/bin/sh" > $out/bin/xz
-echo "exec $builder unxz \"\$@\"" >> $out/bin/xz
-
-chmod +x $out/bin/egrep $out/bin/fgrep $out/bin/xz
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index e1801abcb485..7b6718ae2d80 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -139,7 +139,7 @@ let
 
 
   # Download and unpack the bootstrap tools (coreutils, GCC, Glibc, ...).
-  bootstrapTools = (import (if localSystem.libc == "musl" then ./bootstrap-tools-musl else ./bootstrap-tools) {
+  bootstrapTools = (import (if localSystem.libc == "musl" then ./bootstrap-tools/musl.nix else ./bootstrap-tools/glibc.nix) {
     inherit system bootstrapFiles;
     extraAttrs = lib.optionalAttrs config.contentAddressedByDefault {
       __contentAddressed = true;
diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index 192496e549d2..5796154b6b53 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -59,12 +59,12 @@ rec {
       };
     in
     if (stdenv.hostPlatform.libc == "glibc") then
-    import ./bootstrap-tools {
+    import ./bootstrap-tools/glibc.nix {
       inherit (stdenv.buildPlatform) system; # Used to determine where to build
       inherit bootstrapFiles extraAttrs;
     }
     else if (stdenv.hostPlatform.libc == "musl") then
-    import ./bootstrap-tools-musl {
+    import ./bootstrap-tools/musl.nix {
       inherit (stdenv.buildPlatform) system; # Used to determine where to build
       inherit bootstrapFiles extraAttrs;
     }
