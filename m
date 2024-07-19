From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] musl: a huge rewrite
Date: Fri, 19 Jul 2024 02:41:19 +0000
Message-ID: <328327.patch.adfda20e8ccd@nixpkgs.nixlore.dev>
In-Reply-To: <328327@nixpkgs.nixlore.dev>
References: <328327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328327/commits/adfda20e8ccda41c4267bafaeaa2ad3e1e00f815
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, let's go:

- The sources were detached to a separated file, so that we can track them more
  easily.
  - Indeed some files came from Alpine Linux aports repo, however they borrowed
    from NetBSD; ideally we should pick them from their origins.
- The sources are treated as packages, with pname, version and src well-defined.

- The usage of null as default is too error-prone, as demonstrated by an old
  Emacs refactor we did.
  - I have grepped the Nixpkgs and I have not found references that nullified
    linuxHeaders.
- finalAttrs design pattern
- SRI hashes
- Use `output*` variables
- strictDeps
  - set as false so we can track it later when true
- env vars inside env
- Remove comments from Bash code
  - Bash is to assembly as Nix is to Haskell.
    Bash is plumbing, and comments inside it has few to no value; indeed they
    have negative value, given that they are no-ops *and* cause mass rebuilds.
  - A more or less elegant solution employed by our Emacs expression is to
    concatenate strings.
- use pushd/popd instead of subshell
- passthru
- meta:
  - get rid of nested with
  - longDescription

Phew!
---
 pkgs/by-name/mu/musl/package.nix | 275 +++++++++++++++++--------------
 pkgs/by-name/mu/musl/sources.nix |  78 +++++++++
 2 files changed, 230 insertions(+), 123 deletions(-)
 create mode 100644 pkgs/by-name/mu/musl/sources.nix

diff --git a/pkgs/by-name/mu/musl/package.nix b/pkgs/by-name/mu/musl/package.nix
index f308a9c667b6..d8922bdb1ea5 100644
--- a/pkgs/by-name/mu/musl/package.nix
+++ b/pkgs/by-name/mu/musl/package.nix
@@ -1,164 +1,193 @@
-{ stdenv, lib, fetchurl
-, linuxHeaders ? null
-, useBSDCompatHeaders ? true
+{
+  lib,
+  callPackage,
+  fetchurl,
+  linuxHeaders,
+  stdenv,
+  # Boolean flags
+  hasLinuxHeaders ? true,
+  useBSDCompatHeaders ? true,
 }:
 let
-  cdefs_h = fetchurl {
-    name = "sys-cdefs.h";
-    url = "https://git.alpinelinux.org/aports/plain/main/libc-dev/sys-cdefs.h?id=7ca0ed62d4c0d713d9c7dd5b9a077fba78bce578";
-    sha256 = "16l3dqnfq0f20rzbkhc38v74nqcsh9n3f343bpczqq8b1rz6vfrh";
-  };
-  queue_h = fetchurl {
-    name = "sys-queue.h";
-    url = "http://git.alpinelinux.org/aports/plain/main/libc-dev/sys-queue.h?id=7ca0ed62d4c0d713d9c7dd5b9a077fba78bce578";
-    sha256 = "12qm82id7zys92a1qh2l1qf2wqgq6jr4qlbjmqyfffz3s3nhfd61";
-  };
-  tree_h = fetchurl {
-    name = "sys-tree.h";
-    url = "http://git.alpinelinux.org/aports/plain/main/libc-dev/sys-tree.h?id=7ca0ed62d4c0d713d9c7dd5b9a077fba78bce578";
-    sha256 = "14igk6k00bnpfw660qhswagyhvr0gfqg4q55dxvaaq7ikfkrir71";
-  };
-
-  stack_chk_fail_local_c = fetchurl {
-    name = "__stack_chk_fail_local.c";
-    url = "https://git.alpinelinux.org/aports/plain/main/musl/__stack_chk_fail_local.c?id=9afbe3cbbf4c30ff23c733218c3c03d7e8c6461d";
-    sha256 = "1nhkzzy9pklgjcq2yg89d3l18jif331srd3z3vhy5qwxl1spv6i9";
-  };
-
-  # iconv tool, implemented by musl author.
-  # Original: http://git.etalabs.net/cgit/noxcuse/plain/src/iconv.c?id=02d288d89683e99fd18fe9f54d4e731a6c474a4f
-  # We use copy from Alpine which fixes error messages, see:
-  # https://git.alpinelinux.org/aports/commit/main/musl/iconv.c?id=a3d97e95f766c9c378194ee49361b375f093b26f
-  iconv_c = fetchurl {
-    name = "iconv.c";
-    url = "https://git.alpinelinux.org/aports/plain/main/musl/iconv.c?id=a3d97e95f766c9c378194ee49361b375f093b26f";
-    sha256 = "1mzxnc2ncq8lw9x6n7p00fvfklc9p3wfv28m68j0dfz5l8q2k6pp";
-  };
-
-  arch = if stdenv.hostPlatform.isx86_64
-    then "x86_64"
-    else if stdenv.hostPlatform.isx86_32
-      then "i386"
-      else null;
-
+  sources = callPackage ./sources.nix { };
+  arch =
+    if stdenv.hostPlatform.isx86_64 then
+      "x86_64"
+    else if stdenv.hostPlatform.isx86_32 then
+      "i386"
+    else null;
 in
-stdenv.mkDerivation rec {
-  pname = "musl";
-  version = "1.2.3";
-
-  src = fetchurl {
-    url    = "https://musl.libc.org/releases/${pname}-${version}.tar.gz";
-    sha256 = "sha256-fVsLYGJSHkYn4JnkydyCSNMqMChelZt+7Kp4DPjP1KQ=";
-  };
-
-  enableParallelBuilding = true;
-
-  # Disable auto-adding stack protector flags,
-  # so musl can selectively disable as needed
-  hardeningDisable = [ "stackprotector" ];
-
-  # Leave these, be friendlier to debuggers/perf tools
-  # Don't force them on, but don't force off either
-  postPatch = ''
-    substituteInPlace configure \
-      --replace -fno-unwind-tables "" \
-      --replace -fno-asynchronous-unwind-tables ""
-  '';
+stdenv.mkDerivation (finalAttrs: {
+  inherit (sources.musl) pname version src;
 
   patches = [
     # Minor touchup to build system making dynamic linker symlink relative
     (fetchurl {
       url = "https://raw.githubusercontent.com/openwrt/openwrt/87606e25afac6776d1bbc67ed284434ec5a832b4/toolchain/musl/patches/300-relative.patch";
-      sha256 = "0hfadrycb60sm6hb6by4ycgaqc9sgrhh42k39v8xpmcvdzxrsq2n";
+      hash = "sha256-VmCd+2+b1dvRTmMKAmF+OjGsHvPEL7OgqRqYxXxuykE=";
     })
 
-    # fix parsing lines with optional fields in fstab etc. NOTE: Remove for the next release since it has been merged upstream
+    # fix parsing lines with optional fields in fstab etc.
+    # NOTE: Remove for the next release since it has been merged upstream
     (fetchurl {
       url = "https://git.musl-libc.org/cgit/musl/patch/?id=751bee0ee727e8d8b003c87cff77ac76f1dbecd6";
-      sha256 = "sha256-qCw132TCSaZrkISmtDb8Q8ufyt8sAJdwACkvfwuoi/0=";
+      hash = "sha256-qCw132TCSaZrkISmtDb8Q8ufyt8sAJdwACkvfwuoi/0=";
     })
   ];
-  CFLAGS = [ "-fstack-protector-strong" ]
-    ++ lib.optional stdenv.hostPlatform.isPower "-mlong-double-64";
+
+  env = {
+    NIX_DONT_SET_RPATH = true;
+    CFLAGS = toString ([
+      "-fstack-protector-strong"
+    ] ++ lib.optionals stdenv.hostPlatform.isPower [
+      "-mlong-double-64"
+    ]);
+  };
 
   configureFlags = [
-    "--enable-shared"
-    "--enable-static"
-    "--enable-debug"
-    "--enable-wrapper=all"
+    (lib.enableFeature true "shared")
+    (lib.enableFeature true "static")
+    (lib.enableFeature true "debug")
+    (lib.enableFeatureAs true "wrapper" "all")
     "--syslibdir=${placeholder "out"}/lib"
   ];
 
-  outputs = [ "out" "bin" "dev" ];
+  outputs = [
+    "out"
+    "bin"
+    "dev"
+  ];
+
+  outputLib = "out";
+
+  # Disable auto-adding stack protector flags, so musl can selectively disable
+  # as needed
+  hardeningDisable = [ "stackprotector" ];
+
+  enableParallelBuilding = true;
 
   dontDisableStatic = true;
+
   dontAddStaticConfigureFlags = true;
+
   separateDebugInfo = true;
 
-  NIX_DONT_SET_RPATH = true;
+  # Set this explicitly so we can track it later
+  strictDeps = false;
 
-  preBuild = ''
-    ${lib.optionalString (stdenv.targetPlatform.libc == "musl" && stdenv.targetPlatform.isx86_32)
-    "# the -x c flag is required since the file extension confuses gcc
-    # that detect the file as a linker script.
-    $CC -x c -c ${stack_chk_fail_local_c} -o __stack_chk_fail_local.o
+  # Let's be friendlier to debuggers/perf tools
+  # Neither force them on, nor force them off
+  postPatch = ''
+    substituteInPlace configure \
+      --replace-fail -fno-unwind-tables "" \
+      --replace-fail -fno-asynchronous-unwind-tables ""
+  '';
+
+  # the `-x c` flag is required here because the file extension confuses gcc,
+  # that will regard the file as a linker script.
+  preBuild = lib.optionalString (stdenv.targetPlatform.libc == "musl" && stdenv.targetPlatform.isx86_32) ''
+    $CC -x c -c ${sources.stack_chk_fail_local_c.src} -o __stack_chk_fail_local.o
     $AR r libssp_nonshared.a __stack_chk_fail_local.o"
-    }
   '';
 
-  postInstall = ''
-    # Not sure why, but link in all but scsi directory as that's what uclibc/glibc do.
-    # Apparently glibc provides scsi itself?
-    (cd $dev/include && ln -s $(ls -d ${linuxHeaders}/include/* | grep -v "scsi$") .)
+  postInstall = lib.concatStringsSep "\n" [
+    # Not sure why, but link in all but scsi directory as that's what
+    # uclibc/glibc do. Apparently glibc provides scsi itself?
+    (lib.optionalString hasLinuxHeaders
+      ''
+        pushd ''${!outputDev}/include
+        ln -s $(ls -d ${linuxHeaders}/include/* | grep -v "scsi$") .
+        popd
+      '')
 
-    ${lib.optionalString (stdenv.targetPlatform.libc == "musl" && stdenv.targetPlatform.isx86_32)
-      "install -D libssp_nonshared.a $out/lib/libssp_nonshared.a"
-    }
+    (lib.optionalString (stdenv.targetPlatform.libc == "musl" && stdenv.targetPlatform.isx86_32)
+      ''install -D libssp_nonshared.a ''${!outputLib}/lib/libssp_nonshared.a'')
 
     # Create 'ldd' symlink, builtin
-    ln -s $out/lib/libc.so $bin/bin/ldd
+    ''ln -s ''${!outputLib}/lib/libc.so ''${!outputBin}/bin/ldd''
 
     # (impure) cc wrapper around musl for interactive usuage
-    for i in musl-gcc musl-clang ld.musl-clang; do
-      moveToOutput bin/$i $dev
-    done
-    moveToOutput lib/musl-gcc.specs $dev
-    substituteInPlace $dev/bin/musl-gcc \
-      --replace $out/lib/musl-gcc.specs $dev/lib/musl-gcc.specs
+    ''
+      for i in musl-gcc musl-clang ld.musl-clang; do
+        moveToOutput bin/$i ''${!outputDev}
+      done
+      moveToOutput lib/musl-gcc.specs ''${!outputDev}
+      substituteInPlace ''${!outputDev}/bin/musl-gcc \
+        --replace-fail ''${!outputLib}/lib/musl-gcc.specs ''${!outputDev}/lib/musl-gcc.specs
+    ''
 
     # provide 'iconv' utility, using just-built headers, libc/ldso
-    $CC ${iconv_c} -o $bin/bin/iconv \
-      -I$dev/include \
-      -L$out/lib -Wl,-rpath=$out/lib \
-      -lc \
-      -B $out/lib \
-      -Wl,-dynamic-linker=$(ls $out/lib/ld-*)
-  '' + lib.optionalString (arch != null) ''
+    ''
+      $CC ${sources.iconv_c.src} -o ''${!outputBin}/bin/iconv \
+        -I''${!outputDev}/include \
+        -L''${!outputLib}/lib -Wl,-rpath=''${!outputLib}/lib \
+        -lc \
+        -B ''${!outputLib}/lib \
+        -Wl,-dynamic-linker=$(ls ''${!outputLib}/lib/ld-*)
+    ''
     # Create 'libc.musl-$arch' symlink
-    ln -rs $out/lib/libc.so $out/lib/libc.musl-${arch}.so.1
-  '' + lib.optionalString useBSDCompatHeaders ''
-    install -D ${queue_h} $dev/include/sys/queue.h
-    install -D ${cdefs_h} $dev/include/sys/cdefs.h
-    install -D ${tree_h} $dev/include/sys/tree.h
-  '';
+    (lib.optionalString (arch != null)
+      ''ln -rs ''${!outputLib}/lib/libc.so ''${!outputLib}/lib/libc.musl-${arch}.so.1'')
+    (lib.optionalString useBSDCompatHeaders
+      ''
+        install -D ${sources.queue_h.src} ''${!outputDev}/include/sys/queue.h
+        install -D ${sources.cdefs_h.src} ''${!outputDev}/include/sys/cdefs.h
+        install -D ${sources.tree_h.src} ''${!outputDev}/include/sys/tree.h
+      '')
+  ];
 
-  passthru.linuxHeaders = linuxHeaders;
-
-  meta = with lib; {
-    description = "Efficient, small, quality libc implementation";
-    homepage    = "https://musl.libc.org/";
-    changelog   = "https://git.musl-libc.org/cgit/musl/tree/WHATSNEW?h=v${version}";
-    license     = licenses.mit;
-    platforms   = [
-      "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux"
-      "armv7l-linux" "i686-linux" "x86_64-linux" "m68k-linux"
-      "microblaze-linux" "microblazeel-linux" "mips-linux" "mips64-linux"
-      "mipsel-linux" "mips64el-linux" "powerpc64-linux" "powerpc64le-linux"
-      "riscv64-linux" "s390x-linux"
-    ];
-    maintainers = with maintainers; [
+  passthru = {
+    inherit hasLinuxHeaders linuxHeaders;
+  };
+
+  meta = {
+    homepage = "https://musl.libc.org/";
+    description = "Efficient, small libc implementation";
+    longDescription = ''
+      musl, pronounced /mŭs′əl/ (like the word "mussel" or "muscle"), is a
+      "libc", an implementation of the standard library functionality described
+      in the ISO C and POSIX standards, plus common extensions, built on top of
+      the Linux system calls API. While the kernel governs access to hardware,
+      memory, filesystems, and the privileges for accessing these resources,
+      libc is responsible for:
+
+      - providing C bindings for the OS interfaces;
+      - constructing higher-level buffered stdio, memory allocation management,
+        thread creation and synchronization operations, shared library loading,
+        and so on using the lower-level interfaces the kernel provides;
+      - implementing the pure library routines of the C language like strstr,
+        snprintf, strtol, exp, sqrt, etc.
+
+      musl has history and development roots going back to 2005, but was named
+      and first released as musl in 2011, as an alternative to glibc and uClibc
+      with an ambitious goal to meet the needs of both tiny embedded systems and
+      typical desktops and servers.
+    '';
+    changelog = "https://git.musl-libc.org/cgit/musl/tree/WHATSNEW?h=v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       AndersonTorres
       thoughtpolice
     ];
+    platforms = [
+      "aarch64-linux"
+      "armv5tel-linux"
+      "armv6l-linux"
+      "armv7a-linux"
+      "armv7l-linux"
+      "i686-linux"
+      "m68k-linux"
+      "microblaze-linux"
+      "microblazeel-linux"
+      "mips-linux"
+      "mips64-linux"
+      "mips64el-linux"
+      "mipsel-linux"
+      "powerpc64-linux"
+      "powerpc64le-linux"
+      "riscv64-linux"
+      "s390x-linux"
+      "x86_64-linux"
+    ];
   };
-}
+})
diff --git a/pkgs/by-name/mu/musl/sources.nix b/pkgs/by-name/mu/musl/sources.nix
new file mode 100644
index 000000000000..321be326d3ed
--- /dev/null
+++ b/pkgs/by-name/mu/musl/sources.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  fetchurl,
+}:
+
+{
+  # From Alpine, I suppose...
+  cdefs_h = {
+    pname = "sys-cdefs.h";
+    version = "0-unstable-2023-01-21";
+
+    src =  fetchurl {
+      url = "https://git.alpinelinux.org/aports/plain/main/libc-dev/sys-cdefs.h?id=7ca0ed62d4c0d713d9c7dd5b9a077fba78bce578";
+      hash = "sha256-MLttfg4LYfzZXYMMN2yCmmFLzkaDwbl+BsIB7Cxug5o=";
+    };
+  };
+
+  # From NetBSD - should we pick them from original sources?
+  queue_h = {
+    pname = "sys-queue.h";
+    version = "0-unstable-2023-01-21";
+
+    src = fetchurl {
+      url = "http://git.alpinelinux.org/aports/plain/main/libc-dev/sys-queue.h?id=7ca0ed62d4c0d713d9c7dd5b9a077fba78bce578";
+      hash = "sha256-wTQH7dDjO+c8rnJRTLI0+GEuHA5UQByUSNr/06JAFYs=";
+    };
+  };
+
+  # From NetBSD - should we pick them from original sources?
+  tree_h = {
+    pname = "sys-tree.h";
+    version = "0-unstable-2023-01-21";
+
+    src = fetchurl {
+      url = "http://git.alpinelinux.org/aports/plain/main/libc-dev/sys-tree.h?id=7ca0ed62d4c0d713d9c7dd5b9a077fba78bce578";
+      hash = "sha256-4eSYp5vxYKV2b6Vg8rB7IG/on+IaYmAMd9cuAKaZL5I=";
+    };
+  };
+
+  # From Alpine
+  stack_chk_fail_local_c = {
+    pname = "stack-chk-fail-local-c";
+    version = "0-unstable-2013-09-24";
+
+    src = fetchurl {
+      name = "__stack_chk_fail_local.c";
+      url = "https://git.alpinelinux.org/aports/plain/main/musl/__stack_chk_fail_local.c?id=9afbe3cbbf4c30ff23c733218c3c03d7e8c6461d";
+      hash = "sha256-KZp9daCd4+LhHn+0rMMYLkoU6GgJPS8wk4/Om/z/E9o=";
+    };
+  };
+
+  # iconv tool, implemented by musl author.
+  # Original: http://git.etalabs.net/cgit/noxcuse/plain/src/iconv.c?id=02d288d89683e99fd18fe9f54d4e731a6c474a4f
+  # We use the version from Alpine which fixes error messages.
+  iconv_c = {
+    pname = "iconv-c";
+    version = "0-unstable-2014-06-06";
+
+    src = fetchurl {
+      name = "iconv.c";
+      url = "https://git.alpinelinux.org/aports/plain/main/musl/iconv.c?id=a3d97e95f766c9c378194ee49361b375f093b26f";
+      hash = "sha256-95opMKLluwYkMhWJ7fi4idHptgPgHmt64hRhZgWz/dc=";
+    };
+  };
+
+  musl = let
+    self = {
+      pname = "musl";
+      version = "1.2.3";
+
+      src = fetchurl {
+        url = "https://musl.libc.org/releases/musl-${self.version}.tar.gz";
+        hash = "sha256-fVsLYGJSHkYn4JnkydyCSNMqMChelZt+7Kp4DPjP1KQ=";
+      };
+    };
+  in
+    self;
+}
