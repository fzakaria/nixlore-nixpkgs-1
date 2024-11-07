From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] cygwin: package newlib-cygwin as the libc
Date: Thu, 07 Nov 2024 04:29:26 +0000
Message-ID: <354137.patch.4ecdadfa9ae8@nixpkgs.nixlore.dev>
In-Reply-To: <354137@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137/commits/4ecdadfa9ae80270a0ff4946d257a75e920b26db
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/default.nix    |   7 +-
 .../windows/cygwin/after-autogen.patch        | 158 ++++++++++++++++++
 pkgs/os-specific/windows/cygwin/default.nix   |  65 +++++++
 pkgs/os-specific/windows/default.nix          |   3 +
 .../os-specific/windows/mingw-w64/default.nix |  16 ++
 pkgs/top-level/all-packages.nix               |   3 +-
 6 files changed, 250 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/os-specific/windows/cygwin/after-autogen.patch
 create mode 100644 pkgs/os-specific/windows/cygwin/default.nix

diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index d5d59adabb74..8e682b419f0d 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -245,7 +245,12 @@ pipe ((callFile ./common/builder.nix {}) ({
                '-s' # workaround for hitting hydra log limit
                'LIMITS_H_TEST=false'
             )
-          '');
+          '')
+      + optionalString targetPlatform.isCygwin (''
+        substituteInPlace gcc/config/i386/cygwin.h \
+          --replace '../../include/w32api' "${libcCross}/include/w32api" \
+          --replace '../include/w32api' "${libcCross}/include/w32api"
+      '');
 
   inherit noSysDirs staticCompiler withoutTargetLibc
     libcCross crossMingw;
diff --git a/pkgs/os-specific/windows/cygwin/after-autogen.patch b/pkgs/os-specific/windows/cygwin/after-autogen.patch
new file mode 100644
index 000000000000..fa4748093e33
--- /dev/null
+++ b/pkgs/os-specific/windows/cygwin/after-autogen.patch
@@ -0,0 +1,158 @@
+--- winsup/configure.old	2024-11-01 22:38:21.005768397 +1100
++++ winsup/configure	2024-11-01 22:39:33.247435255 +1100
+@@ -3970,155 +3970,6 @@
+ _ACEOF
+ ac_clean_files_save=$ac_clean_files
+ ac_clean_files="$ac_clean_files a.out a.out.dSYM a.exe b.out"
+-# Try to create an executable without -o first, disregard a.out.
+-# It will help us diagnose broken compilers, and finding out an intuition
+-# of exeext.
+-{ printf "%s\n" "$as_me:${as_lineno-$LINENO}: checking whether the C compiler works" >&5
+-printf %s "checking whether the C compiler works... " >&6; }
+-ac_link_default=`printf "%s\n" "$ac_link" | sed 's/ -o *conftest[^ ]*//'`
+-
+-# The possible output files:
+-ac_files="a.out conftest.exe conftest a.exe a_out.exe b.out conftest.*"
+-
+-ac_rmfiles=
+-for ac_file in $ac_files
+-do
+-  case $ac_file in
+-    *.$ac_ext | *.xcoff | *.tds | *.d | *.pdb | *.xSYM | *.bb | *.bbg | *.map | *.inf | *.dSYM | *.o | *.obj ) ;;
+-    * ) ac_rmfiles="$ac_rmfiles $ac_file";;
+-  esac
+-done
+-rm -f $ac_rmfiles
+-
+-if { { ac_try="$ac_link_default"
+-case "(($ac_try" in
+-  *\"* | *\`* | *\\*) ac_try_echo=\$ac_try;;
+-  *) ac_try_echo=$ac_try;;
+-esac
+-eval ac_try_echo="\"\$as_me:${as_lineno-$LINENO}: $ac_try_echo\""
+-printf "%s\n" "$ac_try_echo"; } >&5
+-  (eval "$ac_link_default") 2>&5
+-  ac_status=$?
+-  printf "%s\n" "$as_me:${as_lineno-$LINENO}: \$? = $ac_status" >&5
+-  test $ac_status = 0; }
+-then :
+-  # Autoconf-2.13 could set the ac_cv_exeext variable to 'no'.
+-# So ignore a value of 'no', otherwise this would lead to 'EXEEXT = no'
+-# in a Makefile.  We should not override ac_cv_exeext if it was cached,
+-# so that the user can short-circuit this test for compilers unknown to
+-# Autoconf.
+-for ac_file in $ac_files ''
+-do
+-  test -f "$ac_file" || continue
+-  case $ac_file in
+-    *.$ac_ext | *.xcoff | *.tds | *.d | *.pdb | *.xSYM | *.bb | *.bbg | *.map | *.inf | *.dSYM | *.o | *.obj )
+-	;;
+-    [ab].out )
+-	# We found the default executable, but exeext='' is most
+-	# certainly right.
+-	break;;
+-    *.* )
+-	if test ${ac_cv_exeext+y} && test "$ac_cv_exeext" != no;
+-	then :; else
+-	   ac_cv_exeext=`expr "$ac_file" : '[^.]*\(\..*\)'`
+-	fi
+-	# We set ac_cv_exeext here because the later test for it is not
+-	# safe: cross compilers may not add the suffix if given an '-o'
+-	# argument, so we may need to know it at that point already.
+-	# Even if this section looks crufty: it has the advantage of
+-	# actually working.
+-	break;;
+-    * )
+-	break;;
+-  esac
+-done
+-test "$ac_cv_exeext" = no && ac_cv_exeext=
+-
+-else case e in #(
+-  e) ac_file='' ;;
+-esac
+-fi
+-if test -z "$ac_file"
+-then :
+-  { printf "%s\n" "$as_me:${as_lineno-$LINENO}: result: no" >&5
+-printf "%s\n" "no" >&6; }
+-printf "%s\n" "$as_me: failed program was:" >&5
+-sed 's/^/| /' conftest.$ac_ext >&5
+-
+-{ { printf "%s\n" "$as_me:${as_lineno-$LINENO}: error: in '$ac_pwd':" >&5
+-printf "%s\n" "$as_me: error: in '$ac_pwd':" >&2;}
+-as_fn_error 77 "C compiler cannot create executables
+-See 'config.log' for more details" "$LINENO" 5; }
+-else case e in #(
+-  e) { printf "%s\n" "$as_me:${as_lineno-$LINENO}: result: yes" >&5
+-printf "%s\n" "yes" >&6; } ;;
+-esac
+-fi
+-{ printf "%s\n" "$as_me:${as_lineno-$LINENO}: checking for C compiler default output file name" >&5
+-printf %s "checking for C compiler default output file name... " >&6; }
+-{ printf "%s\n" "$as_me:${as_lineno-$LINENO}: result: $ac_file" >&5
+-printf "%s\n" "$ac_file" >&6; }
+-ac_exeext=$ac_cv_exeext
+-
+-rm -f -r a.out a.out.dSYM a.exe conftest$ac_cv_exeext b.out
+-ac_clean_files=$ac_clean_files_save
+-{ printf "%s\n" "$as_me:${as_lineno-$LINENO}: checking for suffix of executables" >&5
+-printf %s "checking for suffix of executables... " >&6; }
+-if { { ac_try="$ac_link"
+-case "(($ac_try" in
+-  *\"* | *\`* | *\\*) ac_try_echo=\$ac_try;;
+-  *) ac_try_echo=$ac_try;;
+-esac
+-eval ac_try_echo="\"\$as_me:${as_lineno-$LINENO}: $ac_try_echo\""
+-printf "%s\n" "$ac_try_echo"; } >&5
+-  (eval "$ac_link") 2>&5
+-  ac_status=$?
+-  printf "%s\n" "$as_me:${as_lineno-$LINENO}: \$? = $ac_status" >&5
+-  test $ac_status = 0; }
+-then :
+-  # If both 'conftest.exe' and 'conftest' are 'present' (well, observable)
+-# catch 'conftest.exe'.  For instance with Cygwin, 'ls conftest' will
+-# work properly (i.e., refer to 'conftest.exe'), while it won't with
+-# 'rm'.
+-for ac_file in conftest.exe conftest conftest.*; do
+-  test -f "$ac_file" || continue
+-  case $ac_file in
+-    *.$ac_ext | *.xcoff | *.tds | *.d | *.pdb | *.xSYM | *.bb | *.bbg | *.map | *.inf | *.dSYM | *.o | *.obj ) ;;
+-    *.* ) ac_cv_exeext=`expr "$ac_file" : '[^.]*\(\..*\)'`
+-	  break;;
+-    * ) break;;
+-  esac
+-done
+-else case e in #(
+-  e) { { printf "%s\n" "$as_me:${as_lineno-$LINENO}: error: in '$ac_pwd':" >&5
+-printf "%s\n" "$as_me: error: in '$ac_pwd':" >&2;}
+-as_fn_error $? "cannot compute suffix of executables: cannot compile and link
+-See 'config.log' for more details" "$LINENO" 5; } ;;
+-esac
+-fi
+-rm -f conftest conftest$ac_cv_exeext
+-{ printf "%s\n" "$as_me:${as_lineno-$LINENO}: result: $ac_cv_exeext" >&5
+-printf "%s\n" "$ac_cv_exeext" >&6; }
+-
+-rm -f conftest.$ac_ext
+-EXEEXT=$ac_cv_exeext
+-ac_exeext=$EXEEXT
+-cat confdefs.h - <<_ACEOF >conftest.$ac_ext
+-/* end confdefs.h.  */
+-#include <stdio.h>
+-int
+-main (void)
+-{
+-FILE *f = fopen ("conftest.out", "w");
+- if (!f)
+-  return 1;
+- return ferror (f) || fclose (f) != 0;
+-
+-  ;
+-  return 0;
+-}
+-_ACEOF
+-ac_clean_files="$ac_clean_files conftest.out"
+ # Check that the compiler produces executables we can run.  If not, either
+ # the compiler is broken, or we cross compile.
+ { printf "%s\n" "$as_me:${as_lineno-$LINENO}: checking whether we are cross compiling" >&5
diff --git a/pkgs/os-specific/windows/cygwin/default.nix b/pkgs/os-specific/windows/cygwin/default.nix
new file mode 100644
index 000000000000..a5b95f2b5b90
--- /dev/null
+++ b/pkgs/os-specific/windows/cygwin/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  cygwin_headers,
+  buildPackages,
+  automake,
+  autoconf,
+  bison,
+  cocom-tool-set,
+  flex,
+  perl,
+  mingw_w64,
+}:
+
+stdenv.mkDerivation {
+  pname = "cygwin";
+
+  inherit (cygwin_headers)
+    version
+    src
+    meta
+    patches
+    ;
+
+  preConfigure = ''
+    pushd winsup
+    aclocal --force
+    autoconf -f
+    automake -ac
+    rm -rf autom4te.cache
+    popd
+    patch -p0 -i ${./after-autogen.patch}
+  '';
+
+  postPatch = ''
+    patchShebangs --build winsup/cygwin/scripts
+  '';
+
+  env.CXXFLAGS_FOR_TARGET = "-Wno-error";
+
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+  nativeBuildInputs = [
+    autoconf
+    automake
+    bison
+    cocom-tool-set
+    flex
+    perl
+  ];
+  buildInputs = [ mingw_w64 ];
+
+  hardeningDisable = [ "fortify" ];
+  configurePlatforms = [
+    "build"
+    "target"
+  ];
+  configureFlags = [
+    "--disable-shared"
+    "--disable-doc"
+    "--enable-static"
+    "--disable-dumper"
+    "--with-cross-bootstrap"
+    "ac_cv_prog_CC=gcc"
+  ];
+}
diff --git a/pkgs/os-specific/windows/default.nix b/pkgs/os-specific/windows/default.nix
index e886ce2c6b6f..00e88760d86d 100644
--- a/pkgs/os-specific/windows/default.nix
+++ b/pkgs/os-specific/windows/default.nix
@@ -15,6 +15,9 @@ lib.makeScope newScope (
 
     dlfcn = callPackage ./dlfcn { };
 
+    cygwin = callPackage ./cygwin {
+      stdenv = stdenvNoLibc;
+    };
     cygwin_headers = callPackage ./cygwin/headers.nix { };
 
     mingwrt = callPackage ./mingwrt { };
diff --git a/pkgs/os-specific/windows/mingw-w64/default.nix b/pkgs/os-specific/windows/mingw-w64/default.nix
index 1f2b04d7a89f..d490debcebb0 100644
--- a/pkgs/os-specific/windows/mingw-w64/default.nix
+++ b/pkgs/os-specific/windows/mingw-w64/default.nix
@@ -33,6 +33,22 @@ stdenv.mkDerivation {
     (lib.enableFeature stdenv.hostPlatform.isAarch64 "libarm64")
   ];
 
+  postInstall = lib.optionalString stdenv.targetPlatform.isCygwin ''
+    cd $out/lib
+    ln -fs w32api/libkernel32.a .
+    ln -fs w32api/libuser32.a .
+    ln -fs w32api/libadvapi32.a .
+    ln -fs w32api/libshell32.a .
+    ln -fs w32api/libgdi32.a .
+    ln -fs w32api/libcomdlg32.a .
+    ln -fs w32api/libntdll.a .
+    ln -fs w32api/libnetapi32.a .
+    ln -fs w32api/libpsapi.a .
+    ln -fs w32api/libuserenv.a .
+    ln -fs w32api/libnetapi32.a .
+    ln -fs w32api/libdbghelp.a .
+  '';
+
   enableParallelBuilding = true;
 
   nativeBuildInputs = [ autoreconfHook ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b51ec2f307e..fef945edbb7a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14462,7 +14462,7 @@ with pkgs;
         isl = if !stdenv.hostPlatform.isDarwin then isl_0_20 else null;
 
         withoutTargetLibc = true;
-        langCC = false;
+        langCC = stdenv.targetPlatform.isCygwin; # can't compile libcygwin1.a without C++
         libcCross = libcCross1;
         targetPackages.stdenv.cc.bintools = binutilsNoLibc;
         enableShared =
@@ -19567,6 +19567,7 @@ with pkgs;
     else if name == "musl" then targetPackages.muslCross or muslCross
     else if name == "msvcrt" then targetPackages.windows.mingw_w64 or windows.mingw_w64
     else if name == "ucrt" then targetPackages.windows.mingw_w64 or windows.mingw_w64
+    else if name == "cygwin" then targetPackages.windows.cygwin or windows.cygwin
     else if name == "libSystem" then
       if stdenv.targetPlatform.useiOSPrebuilt
       then targetPackages.darwin.iosSdkPkgs.libraries or darwin.iosSdkPkgs.libraries
