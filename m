From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/87] haskell.compiler: (make built) add libnuma paths to pkg db
Date: Thu, 10 Jul 2025 21:34:52 +0000
Message-ID: <424162.patch.98d795a27258@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162/commits/98d795a2725894ea0fdaf799665c9dd3b2113d92
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We support using GHC outside of stdenv and even inside stdenv the setup
hooks and propagation sometimes fail us. E.g. in pkgsStatic, the
build->build linker won't properly find the (dynamic) libnuma nativeGhc
needs, presumably because the stdenv shell code can't distinguish
between build and host by platform config strings in this case.

In both use cases we need to have GHC correctly set the -L flags which
can be achieved by setting include-dirs and library-dirs in the package
db entry for rts. Curiously, only hadrian does this, so we need to add
an appropriate patch for the make built GHCs.
---
 pkgs/development/compilers/ghc/8.10.7.nix     |  6 ++
 .../ghc/common-make-native-bignum.nix         | 11 +++
 ...8.10-9.2-rts-package-db-libnuma-dirs.patch | 85 +++++++++++++++++++
 .../ghc-9.4-rts-package-db-libnuma-dirs.patch | 85 +++++++++++++++++++
 4 files changed, 187 insertions(+)
 create mode 100644 pkgs/development/compilers/ghc/ghc-8.10-9.2-rts-package-db-libnuma-dirs.patch
 create mode 100644 pkgs/development/compilers/ghc/ghc-9.4-rts-package-db-libnuma-dirs.patch

diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
index 49f0c6b3ec3a..1023487d299a 100644
--- a/pkgs/development/compilers/ghc/8.10.7.nix
+++ b/pkgs/development/compilers/ghc/8.10.7.nix
@@ -368,6 +368,12 @@ stdenv.mkDerivation (
           sha256 = "1rmv3132xhxbka97v0rx7r6larx5f5nnvs4mgm9q3rmgpjyd1vf9";
           includes = [ "libraries/ghci/ghci.cabal.in" ];
         })
+
+        # Correctly record libnuma's library and include directories in the
+        # package db. This fixes linking whenever stdenv and propagation won't
+        # quite pass the correct -L flags to the linker, e.g. when using GHC
+        # outside of stdenv/nixpkgs or build->build compilation in pkgsStatic.
+        ./ghc-8.10-9.2-rts-package-db-libnuma-dirs.patch
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         # Make Block.h compile with c++ compilers. Remove with the next release
diff --git a/pkgs/development/compilers/ghc/common-make-native-bignum.nix b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
index b4916ff57a7c..db2bca2eab70 100644
--- a/pkgs/development/compilers/ghc/common-make-native-bignum.nix
+++ b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
@@ -305,6 +305,17 @@ stdenv.mkDerivation (
 
         # Fix docs build with Sphinx >= 7 https://gitlab.haskell.org/ghc/ghc/-/issues/24129
         ./docs-sphinx-7.patch
+
+        # Correctly record libnuma's library and include directories in the
+        # package db. This fixes linking whenever stdenv and propagation won't
+        # quite pass the correct -L flags to the linker, e.g. when using GHC
+        # outside of stdenv/nixpkgs or build->build compilation in pkgsStatic.
+        (
+          if lib.versionAtLeast version "9.4" then
+            ./ghc-9.4-rts-package-db-libnuma-dirs.patch
+          else
+            ./ghc-8.10-9.2-rts-package-db-libnuma-dirs.patch
+        )
       ]
 
       # Before GHC 9.6, GHC, when used to compile C sources (i.e. to drive the CC), would first
diff --git a/pkgs/development/compilers/ghc/ghc-8.10-9.2-rts-package-db-libnuma-dirs.patch b/pkgs/development/compilers/ghc/ghc-8.10-9.2-rts-package-db-libnuma-dirs.patch
new file mode 100644
index 000000000000..4a5de6403923
--- /dev/null
+++ b/pkgs/development/compilers/ghc/ghc-8.10-9.2-rts-package-db-libnuma-dirs.patch
@@ -0,0 +1,85 @@
+From adef13bb81cdb49a8da8a22db261e48d8c4bbb5d Mon Sep 17 00:00:00 2001
+From: sterni <sternenseemann@systemli.org>
+Date: Thu, 17 Jul 2025 21:21:29 +0200
+Subject: [PATCH] rts: record libnuma include and lib dirs in package conf
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+The --with-libnuma-libraries and --with-libnuma-includes flags were
+originally introduced for hadrian in def486c90ef6f37d81d0d9c6df7544
+and curiously never supported by the make build system — even though
+the addition was made in the 9.0 series and even backported to the
+8.10 series.
+
+While the make build system knows when to link against libnuma, it won't
+enforce its specific directories by adding them to rts.conf in the
+package db. This commit implements this retroactively for the make build
+system, modeled after how make does the same sort of thing for Libdw.
+---
+ mk/config.mk.in     | 4 ++++
+ rts/ghc.mk          | 8 ++++++++
+ rts/package.conf.in | 5 +++--
+ 3 files changed, 15 insertions(+), 2 deletions(-)
+
+diff --git a/mk/config.mk.in b/mk/config.mk.in
+index 35f6e2d087..d2b1329eb5 100644
+--- a/mk/config.mk.in
++++ b/mk/config.mk.in
+@@ -333,6 +333,10 @@ LibdwIncludeDir=@LibdwIncludeDir@
+ #     rts/Libdw.c:set_initial_registers()
+ GhcRtsWithLibdw=$(strip $(if $(filter $(TargetArch_CPP),i386 x86_64 s390x),@UseLibdw@,NO))
+ 
++UseLibNuma=@UseLibNuma@
++LibNumaLibDir=@LibNumaLibDir@
++LibNumaIncludeDir=@LibNumaIncludeDir@
++
+ ################################################################################
+ #
+ #		Paths (see paths.mk)
+diff --git a/rts/ghc.mk b/rts/ghc.mk
+index 9c535def5a..7782c4b768 100644
+--- a/rts/ghc.mk
++++ b/rts/ghc.mk
+@@ -576,6 +576,14 @@ rts_PACKAGE_CPP_OPTS += -DLIBDW_INCLUDE_DIR=
+ rts_PACKAGE_CPP_OPTS += -DLIBDW_LIB_DIR=
+ endif
+ 
++ifeq "$(UseLibNuma)" "YES"
++rts_PACKAGE_CPP_OPTS += -DLIBNUMA_INCLUDE_DIR=$(LibNumaIncludeDir)
++rts_PACKAGE_CPP_OPTS += -DLIBNUMA_LIB_DIR=$(LibNumaLibDir)
++else
++rts_PACKAGE_CPP_OPTS += -DLIBNUMA_INCLUDE_DIR=
++rts_PACKAGE_CPP_OPTS += -DLIBNUMA_LIB_DIR=
++endif
++
+ # -----------------------------------------------------------------------------
+ # dependencies
+ 
+diff --git a/rts/package.conf.in b/rts/package.conf.in
+index 9bdbf3659a..46f728b09a 100644
+--- a/rts/package.conf.in
++++ b/rts/package.conf.in
+@@ -18,9 +18,9 @@ hidden-modules:
+ import-dirs:
+ 
+ #if defined(INSTALLING)
+-library-dirs:           LIB_DIR"/rts" FFI_LIB_DIR LIBDW_LIB_DIR
++library-dirs:           LIB_DIR"/rts" FFI_LIB_DIR LIBDW_LIB_DIR LIBNUMA_LIB_DIR
+ #else /* !INSTALLING */
+-library-dirs:           TOP"/rts/dist/build" FFI_LIB_DIR LIBDW_LIB_DIR
++library-dirs:           TOP"/rts/dist/build" FFI_LIB_DIR LIBDW_LIB_DIR LIBNUMA_LIB_DIR
+ #endif
+ 
+ hs-libraries:   "HSrts" FFI_LIB
+@@ -76,6 +76,7 @@ include-dirs:           TOP"/rts/dist/build"
+                         FFI_INCLUDE_DIR
+                         LIBDW_INCLUDE_DIR
+                         TOP"/includes/dist-install/build"
++                        LIBNUMA_INCLUDE_DIR
+ #endif
+ 
+ includes:               Stg.h
+-- 
+2.49.0
+
diff --git a/pkgs/development/compilers/ghc/ghc-9.4-rts-package-db-libnuma-dirs.patch b/pkgs/development/compilers/ghc/ghc-9.4-rts-package-db-libnuma-dirs.patch
new file mode 100644
index 000000000000..645153b9a2d7
--- /dev/null
+++ b/pkgs/development/compilers/ghc/ghc-9.4-rts-package-db-libnuma-dirs.patch
@@ -0,0 +1,85 @@
+From f9625ba94522bec93b4c5d46ee5fd97f537a7dfa Mon Sep 17 00:00:00 2001
+From: sterni <sternenseemann@systemli.org>
+Date: Thu, 17 Jul 2025 21:21:29 +0200
+Subject: [PATCH] rts: record libnuma include and lib dirs in package conf
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+The --with-libnuma-libraries and --with-libnuma-includes flags were
+originally introduced for hadrian in def486c90ef6f37d81d0d9c6df7544
+and curiously never supported by the make build system — even though
+the addition was made in the 9.0 series and even backported to the
+8.10 series.
+
+While the make build system knows when to link against libnuma, it won't
+enforce its specific directories by adding them to rts.conf in the
+package db. This commit implements this retroactively for the make build
+system, modeled after how make does the same sort of thing for Libdw.
+---
+ mk/config.mk.in     | 4 ++++
+ rts/ghc.mk          | 8 ++++++++
+ rts/package.conf.in | 5 +++--
+ 3 files changed, 15 insertions(+), 2 deletions(-)
+
+diff --git a/mk/config.mk.in b/mk/config.mk.in
+index 2ff2bea9b6..d95f927dbd 100644
+--- a/mk/config.mk.in
++++ b/mk/config.mk.in
+@@ -324,6 +324,10 @@ LibdwIncludeDir=@LibdwIncludeDir@
+ #     rts/Libdw.c:set_initial_registers()
+ GhcRtsWithLibdw=$(strip $(if $(filter $(TargetArch_CPP),i386 x86_64 s390x),@UseLibdw@,NO))
+ 
++UseLibNuma=@UseLibNuma@
++LibNumaLibDir=@LibNumaLibDir@
++LibNumaIncludeDir=@LibNumaIncludeDir@
++
+ ################################################################################
+ #
+ #		Paths (see paths.mk)
+diff --git a/rts/ghc.mk b/rts/ghc.mk
+index 36a82f9f2c..854bb8e013 100644
+--- a/rts/ghc.mk
++++ b/rts/ghc.mk
+@@ -573,6 +573,14 @@ rts_PACKAGE_CPP_OPTS += -DLIBDW_INCLUDE_DIR=
+ rts_PACKAGE_CPP_OPTS += -DLIBDW_LIB_DIR=
+ endif
+ 
++ifeq "$(UseLibNuma)" "YES"
++rts_PACKAGE_CPP_OPTS += -DLIBNUMA_INCLUDE_DIR=$(LibNumaIncludeDir)
++rts_PACKAGE_CPP_OPTS += -DLIBNUMA_LIB_DIR=$(LibNumaLibDir)
++else
++rts_PACKAGE_CPP_OPTS += -DLIBNUMA_INCLUDE_DIR=
++rts_PACKAGE_CPP_OPTS += -DLIBNUMA_LIB_DIR=
++endif
++
+ # -----------------------------------------------------------------------------
+ # dependencies
+ 
+diff --git a/rts/package.conf.in b/rts/package.conf.in
+index cb5a436f5c..9e5ae48adb 100644
+--- a/rts/package.conf.in
++++ b/rts/package.conf.in
+@@ -18,9 +18,9 @@ hidden-modules:
+ import-dirs:
+ 
+ #if defined(INSTALLING)
+-library-dirs:           LIB_DIR FFI_LIB_DIR LIBDW_LIB_DIR
++library-dirs:           LIB_DIR FFI_LIB_DIR LIBDW_LIB_DIR LIBNUMA_LIB_DIR
+ #else /* !INSTALLING */
+-library-dirs:           TOP"/rts/dist-install/build" FFI_LIB_DIR LIBDW_LIB_DIR
++library-dirs:           TOP"/rts/dist-install/build" FFI_LIB_DIR LIBDW_LIB_DIR LIBNUMA_LIB_DIR
+ #endif
+ 
+ hs-libraries:   "HSrts" FFI_LIB
+@@ -74,6 +74,7 @@ include-dirs:           TOP"/rts/include"
+                         TOP"/rts/dist-install/build/include"
+                         FFI_INCLUDE_DIR
+                         LIBDW_INCLUDE_DIR
++                        LIBNUMA_INCLUDE_DIR
+ #endif
+ 
+ includes:               Rts.h
+-- 
+2.49.0
+
