From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] guile_1_8_8: migrate to by-name
Date: Fri, 04 Oct 2024 22:47:13 +0000
Message-ID: <346539.patch.4544446fc83c@nixpkgs.nixlore.dev>
In-Reply-To: <346539@nixpkgs.nixlore.dev>
References: <346539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346539/commits/4544446fc83c8e8ed05506b72eda59b7ca7d3287
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And green-alias it to guile_1_8.
---
 pkgs/by-name/gu/guile_1_8_8/package.nix       | 110 ++++++++++++++++++
 .../gu/guile_1_8_8/patches/0000-cpp-4.5.patch |  24 ++++
 .../patches/0001-CVE-2016-8605.patch          |  59 ++++++++++
 pkgs/by-name/gu/guile_1_8_8/setup-hook.sh     |   7 ++
 pkgs/development/interpreters/guile/1.8.nix   | 110 ------------------
 .../interpreters/guile/CVE-2016-8605.patch    |  59 ----------
 .../interpreters/guile/cpp-4.5.patch          |  24 ----
 .../interpreters/guile/setup-hook-1.8.sh      |   7 --
 pkgs/top-level/all-packages.nix               |   2 +-
 9 files changed, 201 insertions(+), 201 deletions(-)
 create mode 100644 pkgs/by-name/gu/guile_1_8_8/package.nix
 create mode 100644 pkgs/by-name/gu/guile_1_8_8/patches/0000-cpp-4.5.patch
 create mode 100644 pkgs/by-name/gu/guile_1_8_8/patches/0001-CVE-2016-8605.patch
 create mode 100644 pkgs/by-name/gu/guile_1_8_8/setup-hook.sh
 delete mode 100644 pkgs/development/interpreters/guile/1.8.nix
 delete mode 100644 pkgs/development/interpreters/guile/CVE-2016-8605.patch
 delete mode 100644 pkgs/development/interpreters/guile/cpp-4.5.patch
 delete mode 100644 pkgs/development/interpreters/guile/setup-hook-1.8.sh

diff --git a/pkgs/by-name/gu/guile_1_8_8/package.nix b/pkgs/by-name/gu/guile_1_8_8/package.nix
new file mode 100644
index 000000000000..aca1923614ea
--- /dev/null
+++ b/pkgs/by-name/gu/guile_1_8_8/package.nix
@@ -0,0 +1,110 @@
+{ lib
+, stdenv
+, fetchurl
+, buildPackages
+, gawk
+, gmp
+, libtool
+, makeWrapper
+, pkg-config
+, pkgsBuildBuild
+, readline
+}:
+
+stdenv.mkDerivation rec {
+  pname = "guile";
+  version = "1.8.8";
+
+  src = fetchurl {
+    url = "mirror://gnu/${pname}/${pname}-${version}.tar.gz";
+    sha256 = "0l200a0v7h8bh0cwz6v7hc13ds39cgqsmfrks55b1rbj5vniyiy3";
+  };
+
+  outputs = [ "out" "dev" "info" ];
+  setOutputFlags = false; # $dev gets into the library otherwise
+
+  # GCC 4.6 raises a number of set-but-unused warnings.
+  configureFlags = [
+    "--disable-error-on-warning"
+  ]
+  # Guile needs patching to preset results for the configure tests about
+  # pthreads, which work only in native builds.
+  ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform)
+    "--with-threads=no";
+
+  depsBuildBuild = [
+    buildPackages.stdenv.cc
+  ]
+  ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform)
+    pkgsBuildBuild.guile_1_8;
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+  ];
+  buildInputs = [
+    libtool
+    readline
+  ];
+  propagatedBuildInputs = [
+    gmp
+
+    # XXX: These ones aren't normally needed here, but `libguile*.la' has '-l'
+    # flags for them without corresponding '-L' flags. Adding them here will add
+    # the needed `-L' flags.  As for why the `.la' file lacks the `-L' flags,
+    # see below.
+    libtool
+  ];
+
+  patches = [
+    # Fix doc snarfing with GCC 4.5.
+    ./patches/0000-cpp-4.5.patch
+    # Self explanatory
+    ./patches/0001-CVE-2016-8605.patch
+  ];
+
+  preBuild = ''
+    sed -e '/lt_dlinit/a  lt_dladdsearchdir("'$out/lib'");' -i libguile/dynl.c
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/guile-snarf --prefix PATH : "${gawk}/bin"
+  ''
+  # XXX: See http://thread.gmane.org/gmane.comp.lib.gnulib.bugs/18903 for
+  # why `--with-libunistring-prefix' and similar options coming from
+  # `AC_LIB_LINKFLAGS_BODY' don't work on NixOS/x86_64.
+  + ''
+    sed -i "$out/lib/pkgconfig/guile"-*.pc    \
+        -e "s|-lltdl|-L${libtool.lib}/lib -lltdl|g"
+  '';
+
+  # One test fails.
+  # ERROR: file: "libtest-asmobs", message: "file not found"
+  # This is fixed here:
+  # <https://git.savannah.gnu.org/cgit/guile.git/commit/?h=branch_release-1-8&id=a0aa1e5b69d6ef0311aeea8e4b9a94eae18a1aaf>.
+  doCheck = false;
+  doInstallCheck = doCheck;
+
+  setupHook = ./setup-hook.sh;
+
+  passthru = {
+    effectiveVersion = lib.versions.majorMinor version;
+    siteCcacheDir = "lib/guile/site-ccache";
+    siteDir = "share/guile/site";
+  };
+
+  meta = with lib; {
+    homepage = "https://www.gnu.org/software/guile/";
+    description = "Embeddable Scheme implementation";
+    longDescription = ''
+      GNU Guile is an implementation of the Scheme programming language, with
+      support for many SRFIs, packaged for use in a wide variety of
+      environments.  In addition to implementing the R5RS Scheme standard and a
+      large subset of R6RS, Guile includes a module system, full access to POSIX
+      system calls, networking support, multiple threads, dynamic linking, a
+      foreign function call interface, and powerful string processing.
+    '';
+    license = licenses.lgpl3Plus;
+    maintainers = with maintainers; [ ludo ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/by-name/gu/guile_1_8_8/patches/0000-cpp-4.5.patch b/pkgs/by-name/gu/guile_1_8_8/patches/0000-cpp-4.5.patch
new file mode 100644
index 000000000000..7e7671f0da09
--- /dev/null
+++ b/pkgs/by-name/gu/guile_1_8_8/patches/0000-cpp-4.5.patch
@@ -0,0 +1,24 @@
+Fix doc snarfing with GCC 4.5.
+From <http://git.savannah.gnu.org/cgit/guile.git/commit/?h=branch_release-1-8&id=aac41d28358cea594bb30f6e547afb82bb6004a6>.
+
+diff --git a/scripts/snarf-check-and-output-texi b/scripts/snarf-check-and-output-texi
+index ea33e17..8cd42e8 100755
+--- a/scripts/snarf-check-and-output-texi
++++ b/scripts/snarf-check-and-output-texi
+@@ -267,6 +267,17 @@ exec ${GUILE-guile} -l $0 -c "(apply $main (cdr (command-line)))" "$@"
+       (set! *file* file)
+       (set! *line* line))
+ 
++     ;; newer gccs like to throw around more location markers into the
++     ;; preprocessed source; these (hash . hash) bits are what they translate to
++     ;; in snarfy terms.
++     (('location ('string . file) ('int . line) ('hash . 'hash))
++      (set! *file* file)
++      (set! *line* line))
++
++     (('location ('hash . 'hash) ('string . file) ('int . line) ('hash . 'hash))
++      (set! *file* file)
++      (set! *line* line))
++
+      (('arglist rest ...)
+       (set! *args* (do-arglist rest)))
diff --git a/pkgs/by-name/gu/guile_1_8_8/patches/0001-CVE-2016-8605.patch b/pkgs/by-name/gu/guile_1_8_8/patches/0001-CVE-2016-8605.patch
new file mode 100644
index 000000000000..2fc281357ca8
--- /dev/null
+++ b/pkgs/by-name/gu/guile_1_8_8/patches/0001-CVE-2016-8605.patch
@@ -0,0 +1,59 @@
+commit d514e3fc42eb14a1bc5846b27ef89f50ba3a5d48
+Author: Ludovic Courtès <ludo@gnu.org>
+Date:   Tue Oct 11 10:14:26 2016 +0200
+
+    Remove 'umask' calls from 'mkdir'.
+    
+    Fixes <http://bugs.gnu.org/24659>.
+    
+    * libguile/filesys.c (SCM_DEFINE): Remove calls to 'umask' when MODE is
+    unbound; instead, use 0777 as the mode.  Update docstring to clarify
+    this.
+
+diff --git a/libguile/filesys.c b/libguile/filesys.c
+index c8acb13ef..921f765f1 100644
+--- a/libguile/filesys.c
++++ b/libguile/filesys.c
+@@ -1,4 +1,5 @@
+-/* Copyright (C) 1996,1997,1998,1999,2000,2001, 2002, 2004, 2006, 2008 Free Software Foundation, Inc.
++/* Copyright (C) 1996, 1997, 1998, 1999, 2000, 2001, 2002, 2004, 2006,
++ *   2009, 2010, 2011, 2012, 2013, 2014, 2016 Free Software Foundation, Inc.
+  * 
+  * This library is free software; you can redistribute it and/or
+  * modify it under the terms of the GNU Lesser General Public
+@@ -791,26 +792,21 @@ SCM_DEFINE (scm_delete_file, "delete-file", 1, 0, 0,
+ SCM_DEFINE (scm_mkdir, "mkdir", 1, 1, 0,
+             (SCM path, SCM mode),
+ 	    "Create a new directory named by @var{path}.  If @var{mode} is omitted\n"
+-	    "then the permissions of the directory file are set using the current\n"
+-	    "umask.  Otherwise they are set to the decimal value specified with\n"
+-	    "@var{mode}.  The return value is unspecified.")
++	    "then the permissions of the directory are set to @code{#o777}\n"
++	    "masked with the current umask (@pxref{Processes, @code{umask}}).\n"
++	    "Otherwise they are set to the value specified with @var{mode}.\n"
++	    "The return value is unspecified.")
+ #define FUNC_NAME s_scm_mkdir
+ {
+   int rv;
+-  mode_t mask;
++  mode_t c_mode;
+ 
+-  if (SCM_UNBNDP (mode))
+-    {
+-      mask = umask (0);
+-      umask (mask);
+-      STRING_SYSCALL (path, c_path, rv = mkdir (c_path, 0777 ^ mask));
+-    }
+-  else
+-    {
+-      STRING_SYSCALL (path, c_path, rv = mkdir (c_path, scm_to_uint (mode)));
+-    }
++  c_mode = SCM_UNBNDP (mode) ? 0777 : scm_to_uint (mode);
++
++  STRING_SYSCALL (path, c_path, rv = mkdir (c_path, c_mode));
+   if (rv != 0)
+     SCM_SYSERROR;
++
+   return SCM_UNSPECIFIED;
+ }
+ #undef FUNC_NAME
diff --git a/pkgs/by-name/gu/guile_1_8_8/setup-hook.sh b/pkgs/by-name/gu/guile_1_8_8/setup-hook.sh
new file mode 100644
index 000000000000..9a6ffb793a78
--- /dev/null
+++ b/pkgs/by-name/gu/guile_1_8_8/setup-hook.sh
@@ -0,0 +1,7 @@
+addGuileLibPath () {
+    if test -d "$1/share/guile/site"; then
+        addToSearchPath GUILE_LOAD_PATH "$1/share/guile/site"
+    fi
+}
+
+addEnvHooks "$hostOffset" addGuileLibPath
diff --git a/pkgs/development/interpreters/guile/1.8.nix b/pkgs/development/interpreters/guile/1.8.nix
deleted file mode 100644
index 51ac9ba3ed58..000000000000
--- a/pkgs/development/interpreters/guile/1.8.nix
+++ /dev/null
@@ -1,110 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, buildPackages
-, gawk
-, gmp
-, libtool
-, makeWrapper
-, pkg-config
-, pkgsBuildBuild
-, readline
-}:
-
-stdenv.mkDerivation rec {
-  pname = "guile";
-  version = "1.8.8";
-
-  src = fetchurl {
-    url = "mirror://gnu/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "0l200a0v7h8bh0cwz6v7hc13ds39cgqsmfrks55b1rbj5vniyiy3";
-  };
-
-  outputs = [ "out" "dev" "info" ];
-  setOutputFlags = false; # $dev gets into the library otherwise
-
-  # GCC 4.6 raises a number of set-but-unused warnings.
-  configureFlags = [
-    "--disable-error-on-warning"
-  ]
-  # Guile needs patching to preset results for the configure tests about
-  # pthreads, which work only in native builds.
-  ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform)
-    "--with-threads=no";
-
-  depsBuildBuild = [
-    buildPackages.stdenv.cc
-  ]
-  ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform)
-    pkgsBuildBuild.guile_1_8;
-  nativeBuildInputs = [
-    makeWrapper
-    pkg-config
-  ];
-  buildInputs = [
-    libtool
-    readline
-  ];
-  propagatedBuildInputs = [
-    gmp
-
-    # XXX: These ones aren't normally needed here, but `libguile*.la' has '-l'
-    # flags for them without corresponding '-L' flags. Adding them here will add
-    # the needed `-L' flags.  As for why the `.la' file lacks the `-L' flags,
-    # see below.
-    libtool
-  ];
-
-  patches = [
-    # Fix doc snarfing with GCC 4.5.
-    ./cpp-4.5.patch
-    # Self explanatory
-    ./CVE-2016-8605.patch
-  ];
-
-  preBuild = ''
-    sed -e '/lt_dlinit/a  lt_dladdsearchdir("'$out/lib'");' -i libguile/dynl.c
-  '';
-
-  postInstall = ''
-    wrapProgram $out/bin/guile-snarf --prefix PATH : "${gawk}/bin"
-  ''
-  # XXX: See http://thread.gmane.org/gmane.comp.lib.gnulib.bugs/18903 for
-  # why `--with-libunistring-prefix' and similar options coming from
-  # `AC_LIB_LINKFLAGS_BODY' don't work on NixOS/x86_64.
-  + ''
-    sed -i "$out/lib/pkgconfig/guile"-*.pc    \
-        -e "s|-lltdl|-L${libtool.lib}/lib -lltdl|g"
-  '';
-
-  # One test fails.
-  # ERROR: file: "libtest-asmobs", message: "file not found"
-  # This is fixed here:
-  # <https://git.savannah.gnu.org/cgit/guile.git/commit/?h=branch_release-1-8&id=a0aa1e5b69d6ef0311aeea8e4b9a94eae18a1aaf>.
-  doCheck = false;
-  doInstallCheck = doCheck;
-
-  setupHook = ./setup-hook-1.8.sh;
-
-  passthru = {
-    effectiveVersion = lib.versions.majorMinor version;
-    siteCcacheDir = "lib/guile/site-ccache";
-    siteDir = "share/guile/site";
-  };
-
-  meta = with lib; {
-    homepage = "https://www.gnu.org/software/guile/";
-    description = "Embeddable Scheme implementation";
-    longDescription = ''
-      GNU Guile is an implementation of the Scheme programming language, with
-      support for many SRFIs, packaged for use in a wide variety of
-      environments.  In addition to implementing the R5RS Scheme standard and a
-      large subset of R6RS, Guile includes a module system, full access to POSIX
-      system calls, networking support, multiple threads, dynamic linking, a
-      foreign function call interface, and powerful string processing.
-    '';
-    license = licenses.lgpl3Plus;
-    maintainers = with maintainers; [ ludo ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/development/interpreters/guile/CVE-2016-8605.patch b/pkgs/development/interpreters/guile/CVE-2016-8605.patch
deleted file mode 100644
index 2fc281357ca8..000000000000
--- a/pkgs/development/interpreters/guile/CVE-2016-8605.patch
+++ /dev/null
@@ -1,59 +0,0 @@
-commit d514e3fc42eb14a1bc5846b27ef89f50ba3a5d48
-Author: Ludovic Courtès <ludo@gnu.org>
-Date:   Tue Oct 11 10:14:26 2016 +0200
-
-    Remove 'umask' calls from 'mkdir'.
-    
-    Fixes <http://bugs.gnu.org/24659>.
-    
-    * libguile/filesys.c (SCM_DEFINE): Remove calls to 'umask' when MODE is
-    unbound; instead, use 0777 as the mode.  Update docstring to clarify
-    this.
-
-diff --git a/libguile/filesys.c b/libguile/filesys.c
-index c8acb13ef..921f765f1 100644
---- a/libguile/filesys.c
-+++ b/libguile/filesys.c
-@@ -1,4 +1,5 @@
--/* Copyright (C) 1996,1997,1998,1999,2000,2001, 2002, 2004, 2006, 2008 Free Software Foundation, Inc.
-+/* Copyright (C) 1996, 1997, 1998, 1999, 2000, 2001, 2002, 2004, 2006,
-+ *   2009, 2010, 2011, 2012, 2013, 2014, 2016 Free Software Foundation, Inc.
-  * 
-  * This library is free software; you can redistribute it and/or
-  * modify it under the terms of the GNU Lesser General Public
-@@ -791,26 +792,21 @@ SCM_DEFINE (scm_delete_file, "delete-file", 1, 0, 0,
- SCM_DEFINE (scm_mkdir, "mkdir", 1, 1, 0,
-             (SCM path, SCM mode),
- 	    "Create a new directory named by @var{path}.  If @var{mode} is omitted\n"
--	    "then the permissions of the directory file are set using the current\n"
--	    "umask.  Otherwise they are set to the decimal value specified with\n"
--	    "@var{mode}.  The return value is unspecified.")
-+	    "then the permissions of the directory are set to @code{#o777}\n"
-+	    "masked with the current umask (@pxref{Processes, @code{umask}}).\n"
-+	    "Otherwise they are set to the value specified with @var{mode}.\n"
-+	    "The return value is unspecified.")
- #define FUNC_NAME s_scm_mkdir
- {
-   int rv;
--  mode_t mask;
-+  mode_t c_mode;
- 
--  if (SCM_UNBNDP (mode))
--    {
--      mask = umask (0);
--      umask (mask);
--      STRING_SYSCALL (path, c_path, rv = mkdir (c_path, 0777 ^ mask));
--    }
--  else
--    {
--      STRING_SYSCALL (path, c_path, rv = mkdir (c_path, scm_to_uint (mode)));
--    }
-+  c_mode = SCM_UNBNDP (mode) ? 0777 : scm_to_uint (mode);
-+
-+  STRING_SYSCALL (path, c_path, rv = mkdir (c_path, c_mode));
-   if (rv != 0)
-     SCM_SYSERROR;
-+
-   return SCM_UNSPECIFIED;
- }
- #undef FUNC_NAME
diff --git a/pkgs/development/interpreters/guile/cpp-4.5.patch b/pkgs/development/interpreters/guile/cpp-4.5.patch
deleted file mode 100644
index 7e7671f0da09..000000000000
--- a/pkgs/development/interpreters/guile/cpp-4.5.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-Fix doc snarfing with GCC 4.5.
-From <http://git.savannah.gnu.org/cgit/guile.git/commit/?h=branch_release-1-8&id=aac41d28358cea594bb30f6e547afb82bb6004a6>.
-
-diff --git a/scripts/snarf-check-and-output-texi b/scripts/snarf-check-and-output-texi
-index ea33e17..8cd42e8 100755
---- a/scripts/snarf-check-and-output-texi
-+++ b/scripts/snarf-check-and-output-texi
-@@ -267,6 +267,17 @@ exec ${GUILE-guile} -l $0 -c "(apply $main (cdr (command-line)))" "$@"
-       (set! *file* file)
-       (set! *line* line))
- 
-+     ;; newer gccs like to throw around more location markers into the
-+     ;; preprocessed source; these (hash . hash) bits are what they translate to
-+     ;; in snarfy terms.
-+     (('location ('string . file) ('int . line) ('hash . 'hash))
-+      (set! *file* file)
-+      (set! *line* line))
-+
-+     (('location ('hash . 'hash) ('string . file) ('int . line) ('hash . 'hash))
-+      (set! *file* file)
-+      (set! *line* line))
-+
-      (('arglist rest ...)
-       (set! *args* (do-arglist rest)))
diff --git a/pkgs/development/interpreters/guile/setup-hook-1.8.sh b/pkgs/development/interpreters/guile/setup-hook-1.8.sh
deleted file mode 100644
index 9a6ffb793a78..000000000000
--- a/pkgs/development/interpreters/guile/setup-hook-1.8.sh
+++ /dev/null
@@ -1,7 +0,0 @@
-addGuileLibPath () {
-    if test -d "$1/share/guile/site"; then
-        addToSearchPath GUILE_LOAD_PATH "$1/share/guile/site"
-    fi
-}
-
-addEnvHooks "$hostOffset" addGuileLibPath
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e98ee48b794f..5ec186c7013b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16665,7 +16665,7 @@ with pkgs;
 
   gimme-aws-creds = callPackage ../tools/admin/gimme-aws-creds { };
 
-  guile_1_8 = callPackage ../development/interpreters/guile/1.8.nix { };
+  guile_1_8 = guile_1_8_8;
 
   # Needed for autogen
   guile_2_0 = callPackage ../development/interpreters/guile/2.0.nix { };
