From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] liblzf: patches to header & build system, tests
Date: Thu, 27 Feb 2025 23:09:39 +0000
Message-ID: <385666.patch.2228bc075dcb@nixpkgs.nixlore.dev>
In-Reply-To: <385666@nixpkgs.nixlore.dev>
References: <385666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385666/commits/2228bc075dcbf4a0e226f543349530039add37c7
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  - Adds a debian patch wrapping header in extern "C" for C++
  - Includes patch to configure.in and a new Makefile.am to enable
    libtool for shared library and pkg-config file
  - Sets VERSION_INFO to 1:0:0 for the shared library like in Debian[1],
    Ubuntu[2] and Fedora[3]
  - Creates a dev output so pkg-config path is handled automagically
  - Moves tests to passthru.tests and adds test for the executable
  - Moves C file for shared lib tests to separate file
  - Changes description to follow nixpkgs conventions

[1]: https://salsa.debian.org/debian/liblzf/-/blob/0f44198284fd6dce166cd92e7104849bf91c41a8/debian/extras/CMakeLists.txt#L52
[2]: https://git.launchpad.net/ubuntu/+source/liblzf/tree/debian/extras/CMakeLists.txt?h=applied/ubuntu/oracular&id=299acc7828f458f14e0466f118bf57df95538d94#n52
[3]: https://src.fedoraproject.org/rpms/liblzf/blob/53da654eead51a24ac81a28e1b1c531eb1afab28/f/liblzf-3.6-autoconf-20140314.patch#_151
---
 .../li/liblzf/0001-shared_library.patch       |  38 +++++
 pkgs/by-name/li/liblzf/Makefile.am            |  18 +++
 pkgs/by-name/li/liblzf/lib_test.c             |  33 +++++
 pkgs/by-name/li/liblzf/package.nix            | 131 ++++++++++++++----
 4 files changed, 191 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/li/liblzf/0001-shared_library.patch
 create mode 100644 pkgs/by-name/li/liblzf/Makefile.am
 create mode 100644 pkgs/by-name/li/liblzf/lib_test.c

diff --git a/pkgs/by-name/li/liblzf/0001-shared_library.patch b/pkgs/by-name/li/liblzf/0001-shared_library.patch
new file mode 100644
index 000000000000..19da95c0a372
--- /dev/null
+++ b/pkgs/by-name/li/liblzf/0001-shared_library.patch
@@ -0,0 +1,38 @@
+diff --git a/configure.ac b/configure.ac
+index 58316a0..4db359a 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -1,4 +1,5 @@
+-AC_INIT
++# version from postPatch step
++AC_INIT([liblzf], m4_esyscmd_s([cat VERSION]))
+ AC_CONFIG_SRCDIR([lzfP.h])
+ 
+ AC_CONFIG_HEADER(config.h)
+@@ -6,10 +7,18 @@ AC_CONFIG_HEADER(config.h)
+ AC_GNU_SOURCE
+ AC_SYS_LARGEFILE
+ AC_PROG_CC
+-AC_PROG_RANLIB
+ AC_PROG_INSTALL
+ AC_HEADER_STDC
+ 
++AM_INIT_AUTOMAKE([-Wall -Werror foreign])
++AM_PROG_AR
++LT_INIT([])
++
++# Set libtool version from postPatch step
++m4_define([LZF_VERSION_INFO], m4_include([VERSION_INFO]))
++LZF_LT_VERSION_INFO="LZF_VERSION_INFO"
++AC_SUBST([LZF_LT_VERSION_INFO])
++
+ AC_C_CONST
+ AC_C_INLINE
+ AC_CHECK_HEADERS(getopt.h)
+@@ -21,5 +30,5 @@ else
+    AC_MSG_RESULT(no gcc)
+ fi
+ 
+-AC_CONFIG_FILES([Makefile])
++AC_CONFIG_FILES([Makefile liblzf.pc])
+ AC_OUTPUT
diff --git a/pkgs/by-name/li/liblzf/Makefile.am b/pkgs/by-name/li/liblzf/Makefile.am
new file mode 100644
index 000000000000..b95fb72a39b3
--- /dev/null
+++ b/pkgs/by-name/li/liblzf/Makefile.am
@@ -0,0 +1,18 @@
+lib_LTLIBRARIES = liblzf.la
+liblzf_la_SOURCES = lzf_c.c lzf_d.c
+liblzf_la_LDFLAGS = -no-undefined -version-info @LZF_LT_VERSION_INFO@
+
+include_HEADERS = lzf.h lzfP.h
+
+bin_PROGRAMS = lzf
+lzf_SOURCES = lzf.c
+lzf_LDADD = liblzf.la
+
+# skip lzcat since it conflicts with lzma tool
+install-exec-hook:
+	cd $(DESTDIR)$(bindir) && $(LN_S) -f lzf unlzf
+
+pkgconfigdir = $(libdir)/pkgconfig
+pkgconfig_DATA = liblzf.pc
+
+EXTRA_DIST = README LICENSE Changes
diff --git a/pkgs/by-name/li/liblzf/lib_test.c b/pkgs/by-name/li/liblzf/lib_test.c
new file mode 100644
index 000000000000..04655d35a1e4
--- /dev/null
+++ b/pkgs/by-name/li/liblzf/lib_test.c
@@ -0,0 +1,33 @@
+#include "lzf.h"
+#include <stdio.h>
+#include <string.h>
+
+int main(void) {
+  const char *test = "liblzf test for nixpkgs, nixpkgs for test liblzf";
+  const size_t ilen = strlen(test) + 1;
+
+  printf("Test string length: %zu\n", ilen);
+
+  char compressed[100];
+  char decompressed[100];
+
+  unsigned int clen =
+      lzf_compress(test, ilen, compressed, sizeof(compressed));
+  if (!clen)
+    return 1;
+
+  printf("Compressed length: %d\n", clen);
+
+  unsigned int dlen =
+      lzf_decompress(compressed, clen, decompressed, sizeof(decompressed));
+  if (!dlen)
+    return 2;
+
+  if (strcmp(test, decompressed) != 0) {
+    printf("Strings don't match!\n");
+    return 3;
+  }
+
+  printf("Strings match, tests passed!\n");
+  return 0;
+}
diff --git a/pkgs/by-name/li/liblzf/package.nix b/pkgs/by-name/li/liblzf/package.nix
index c28e1dd9a692..b1edd536a1e1 100644
--- a/pkgs/by-name/li/liblzf/package.nix
+++ b/pkgs/by-name/li/liblzf/package.nix
@@ -1,13 +1,20 @@
 {
   lib,
-  fetchurl,
   stdenv,
+  autoreconfHook,
+  fetchDebianPatch,
+  fetchurl,
+  pkg-config,
+  testers,
+  validatePkgConfig,
+  writeText,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "liblzf";
   version = "3.6";
+  shlib_version = "1:0:0"; # for libtool
 
-  # used for changelog and test file
+  # used for changelog
   cvsTag = "rel-${builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
 
   src = fetchurl {
@@ -15,52 +22,118 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-nF3gH3ucyuQMP2GdJqer7JmGwGw20mDBec7dBLiftGo=";
   };
 
-  doCheck = true;
+  patches = [
+    (fetchDebianPatch {
+      inherit (finalAttrs) pname version;
+      debianRevision = "4";
+      patch = "0001-Make-sure-that-the-library-is-linked-with-C-symbols.patch";
+      hash = "sha256-Rgfp/TysRcEJaogOo/Xno+G4HZzj9Loa69DL43Bp1Ok=";
+    })
+    # we patch configure.ac to enable libtool and add a pkg-config file
+    ./0001-shared_library.patch
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    validatePkgConfig
+  ];
+
+  postPatch =
+    let
+      pkgConfigIn = writeText "liblzf.pc.in" ''
+        prefix=@prefix@
+        exec_prefix=@exec_prefix@
+        libdir=@libdir@
+        includedir=@includedir@
+
+        Name: ${finalAttrs.pname}
+        Description: ${finalAttrs.meta.description}
+        URL: ${finalAttrs.meta.homepage}
+        Version: @VERSION@
+        Libs: -L$${libdir} -llzf
+        Cflags: -I$${includedir}
+      '';
+    in
+    ''
+      echo "${finalAttrs.version}" > VERSION
+      echo "${finalAttrs.shlib_version}" > VERSION_INFO
+      cp ${./Makefile.am} ./Makefile.am
+      cp ${pkgConfigIn} ./liblzf.pc.in
+    '';
+
+  outputs = [
+    "out"
+    "dev"
+  ];
 
-  preCheck = ''
-    cat > test.c <<'EOF'
-    #include <stdio.h>
-    #include <string.h>
-    #include "lzf.h"
+  passthru.tests = {
+    pkgConfigTest = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      versionCheck = true;
+    };
 
-    int main(void) {
-        const char *test = "liblzf test for nixpkgs";
-        char compressed[100];
-        char decompressed[100];
+    exeTest = testers.runCommand {
+      name = "${finalAttrs.pname}-exe-test";
+      buildInputs = [ finalAttrs.finalPackage ];
+      script = ''
+        lzf -h 2> /dev/null
 
-        unsigned int clen = lzf_compress(test, strlen(test), compressed, sizeof(compressed));
-        if (!clen) return 1;
+        echo "LZFLZFLZFLZFLZFLZFLZFLZF" > test.txt
 
-        unsigned int dlen = lzf_decompress(compressed, clen, decompressed, sizeof(decompressed));
-        if (!dlen) return 2;
+        # unlzf writes to filename minus ".lzf"
+        cp test.txt test.txt.orig
 
-        decompressed[dlen] = '\0';
-        return strcmp(test, decompressed) != 0;
-    }
-    EOF
-  '';
+        lzf test.txt
+        unlzf test.txt.lzf
 
-  checkPhase = ''
-    runHook preCheck
+        # Compare results
+        if ! cmp -s test.txt test.txt.orig; then
+          echo "Executable test failed: files don't match"
+          exit 1
+        fi
 
-    $CC $CFLAGS -g test.c -o test -L. -llzf -Wl,-rpath,$PWD
+        echo "Decompressed output matches test string (lzf & unlzf)"
 
-    ./test
+        touch $out
+      '';
+    };
 
-    runHook postCheck
-  '';
+    shlibTest = testers.runCommand {
+      name = "${finalAttrs.pname}-shlib-test";
+      inherit stdenv; # with CC
+      nativeBuildInputs = [ pkg-config ];
+      buildInputs = [
+        finalAttrs.finalPackage.dev
+        finalAttrs.finalPackage
+      ];
+      # tests both the library and pkg-config file
+      script = ''
+        $CC -g ${./lib_test.c} -o lib_test \
+          $(pkg-config --cflags --libs liblzf)
+
+        ./lib_test >/dev/null
+
+        echo "Built and tested file linked against liblzf using pkg-config"
+        touch $out
+      '';
+    };
+  };
 
   meta = {
-    homepage = "http://software.schmorp.de/pkg/liblzf.html";
-    description = "LibLZF is a very small data compression library.";
     changelog = "http://cvs.schmorp.de/liblzf/Changes?pathrev=rel-$finalAttrs.cvsTag}";
+    description = "Small data compression library";
+    downloadPage = "http://dist.schmorp.de/liblzf/";
+    homepage = "http://software.schmorp.de/pkg/liblzf.html";
     license = with lib.licenses; [
       bsd2
       gpl2Plus
     ];
+    mainProgram = "lzf";
     maintainers = with lib.maintainers; [
       tetov
     ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "liblzf" ];
   };
 })
