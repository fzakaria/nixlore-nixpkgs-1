From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bluespec: Move package definition into by-name structure
Date: Sat, 19 Oct 2024 18:11:07 +0000
Message-ID: <349833.patch.6570e35f1af2@nixpkgs.nixlore.dev>
In-Reply-To: <349833@nixpkgs.nixlore.dev>
References: <349833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349833/commits/6570e35f1af24d6014714ad0ee69e8bcd20b52bd
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../bl/bluespec/libstp_stub_makefile.patch    |  28 ++++
 pkgs/by-name/bl/bluespec/package.nix          | 138 ++++++++++++++++++
 .../compilers/bluespec/default.nix            | 138 ------------------
 .../bluespec/libstp_stub_makefile.patch       |  28 ----
 pkgs/top-level/all-packages.nix               |   2 +-
 5 files changed, 167 insertions(+), 167 deletions(-)
 create mode 100644 pkgs/by-name/bl/bluespec/libstp_stub_makefile.patch
 create mode 100644 pkgs/by-name/bl/bluespec/package.nix
 delete mode 100644 pkgs/development/compilers/bluespec/default.nix
 delete mode 100644 pkgs/development/compilers/bluespec/libstp_stub_makefile.patch

diff --git a/pkgs/by-name/bl/bluespec/libstp_stub_makefile.patch b/pkgs/by-name/bl/bluespec/libstp_stub_makefile.patch
new file mode 100644
index 000000000000..c714afc670c5
--- /dev/null
+++ b/pkgs/by-name/bl/bluespec/libstp_stub_makefile.patch
@@ -0,0 +1,28 @@
+diff -ru bsc-orig/src/vendor/stp/Makefile bsc-new/src/vendor/stp/Makefile
+--- bsc-orig/src/vendor/stp/Makefile	1969-12-31 16:00:01.000000000 -0800
++++ bsc-new/src/vendor/stp/Makefile	2020-11-12 17:42:40.115143035 -0800
+@@ -9,12 +9,13 @@
+ SRC = src
+ else
+ SRC = src_stub
++SNAME += lib/libstp_stub.so
+ endif
+ 
+ ifeq ($(OSTYPE), Darwin)
+-SNAME=libstp.dylib
++SNAME = lib/libstp.dylib
+ else
+-SNAME=libstp.so.1
++SNAME += lib/libstp.so.1
+ endif
+ 
+ all: install
+@@ -23,7 +24,7 @@
+ 	$(MAKE) -C $(SRC) install
+ 	ln -fsn HaskellIfc include_hs
+ 	install -m 755 -d $(PREFIX)/lib/SAT
+-	install -m 644 lib/$(SNAME) $(PREFIX)/lib/SAT
++	install -m 644 $(SNAME) $(PREFIX)/lib/SAT
+ 
+ clean:
+ 	$(MAKE) -C $(SRC) clean
diff --git a/pkgs/by-name/bl/bluespec/package.nix b/pkgs/by-name/bl/bluespec/package.nix
new file mode 100644
index 000000000000..720dbe84743b
--- /dev/null
+++ b/pkgs/by-name/bl/bluespec/package.nix
@@ -0,0 +1,138 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchurl
+, autoconf
+, automake
+, fontconfig
+, libX11
+, perl
+, flex
+, bison
+, pkg-config
+, tcl
+, tk
+, xorg
+, yices # bsc uses a patched version of yices
+, zlib
+, ghc
+, gmp-static
+, iverilog
+, asciidoctor
+, texliveFull
+, which
+}:
+
+let
+  ghcWithPackages = ghc.withPackages (g: (with g; [ old-time regex-compat syb split ]));
+
+in stdenv.mkDerivation rec {
+  pname = "bluespec";
+  version = "2024.07";
+
+  src = fetchFromGitHub {
+    owner = "B-Lang-org";
+    repo = "bsc";
+    rev = version;
+    sha256 = "sha256-gA/vfAkkM2cuArN99JZVYEWTIJqg82HlC+BHNVS5Ot0=";
+  };
+
+  yices-src = fetchurl {
+    url = "https://github.com/B-Lang-org/bsc/releases/download/${version}/yices-src-for-bsc-${version}.tar.gz";
+    sha256 = "sha256-pyEdCJvmgwOYPMZEtw7aro76tSn/Y/2GcKTyARmIh4E=";
+  };
+
+  enableParallelBuilding = true;
+
+  outputs = [ "out" "doc" ];
+
+  # https://github.com/B-Lang-org/bsc/pull/278 is still applicable, but will probably not be applied as such
+  # there is work ongoing: https://github.com/B-Lang-org/bsc/issues/595 https://github.com/B-Lang-org/bsc/pull/600
+  patches = [ ./libstp_stub_makefile.patch ];
+
+  postUnpack = ''
+    tar -C $sourceRoot/ -xf ${yices-src}
+    chmod -R +rwX $sourceRoot/src/vendor/yices/v2.6/yices2
+  '';
+
+  preBuild = ''
+    patchShebangs \
+      src/Verilog/copy_module.pl \
+      src/comp/update-build-version.sh \
+      src/comp/update-build-system.sh \
+      src/comp/wrapper.sh
+
+    substituteInPlace src/comp/Makefile \
+      --replace 'BINDDIR' 'BINDIR' \
+      --replace 'install-bsc install-bluetcl' 'install-bsc install-bluetcl $(UTILEXES) install-utils'
+
+    # allow running bsc to bootstrap
+    export LD_LIBRARY_PATH=$PWD/inst/lib/SAT
+
+    # use more cores for GHC building, 44 causes heap overflows in ghc, and
+    # there is not much speedup after 8..
+    if [[ $NIX_BUILD_CORES -gt 8 ]] ; then export GHCJOBS=8; else export GHCJOBS=$NIX_BUILD_CORES; fi
+  '';
+
+  buildInputs = yices.buildInputs ++ [
+    fontconfig
+    libX11 # tcltk
+    tcl
+    tk
+    which
+    xorg.libXft
+    zlib
+  ];
+
+  nativeBuildInputs = [
+    automake
+    autoconf
+    asciidoctor
+    bison
+    flex
+    ghcWithPackages
+    perl
+    pkg-config
+    texliveFull
+  ];
+
+  makeFlags = [
+    "release"
+    "NO_DEPS_CHECKS=1" # skip the subrepo check (this deriviation uses yices-src instead of the subrepo)
+    "NOGIT=1" # https://github.com/B-Lang-org/bsc/issues/12
+    "LDCONFIG=ldconfig" # https://github.com/B-Lang-org/bsc/pull/43
+    "STP_STUB=1" # uses yices as a SMT solver and stub out STP
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    gmp-static
+    iverilog
+  ];
+
+  checkTarget = "check-smoke"; # this is the shortest check but "check-suite" tests much more
+
+  installPhase = ''
+    mkdir -p $out
+    mv inst/bin $out
+    mv inst/lib $out
+
+    # fragile, I know..
+    mkdir -p $doc/share/doc/bsc
+    mv inst/README $doc/share/doc/bsc
+    mv inst/ReleaseNotes.* $doc/share/doc/bsc
+    mv inst/doc/*.pdf $doc/share/doc/bsc
+  '';
+
+  meta = {
+    description = "Toolchain for the Bluespec Hardware Definition Language";
+    homepage = "https://github.com/B-Lang-org/bsc";
+    license = lib.licenses.bsd3;
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "bsc";
+    # darwin fails at https://github.com/B-Lang-org/bsc/pull/35#issuecomment-583731562
+    # aarch64 fails, as GHC fails with "ghc: could not execute: opt"
+    maintainers = with lib.maintainers; [ jcumming thoughtpolice ];
+  };
+}
diff --git a/pkgs/development/compilers/bluespec/default.nix b/pkgs/development/compilers/bluespec/default.nix
deleted file mode 100644
index 720dbe84743b..000000000000
--- a/pkgs/development/compilers/bluespec/default.nix
+++ /dev/null
@@ -1,138 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchurl
-, autoconf
-, automake
-, fontconfig
-, libX11
-, perl
-, flex
-, bison
-, pkg-config
-, tcl
-, tk
-, xorg
-, yices # bsc uses a patched version of yices
-, zlib
-, ghc
-, gmp-static
-, iverilog
-, asciidoctor
-, texliveFull
-, which
-}:
-
-let
-  ghcWithPackages = ghc.withPackages (g: (with g; [ old-time regex-compat syb split ]));
-
-in stdenv.mkDerivation rec {
-  pname = "bluespec";
-  version = "2024.07";
-
-  src = fetchFromGitHub {
-    owner = "B-Lang-org";
-    repo = "bsc";
-    rev = version;
-    sha256 = "sha256-gA/vfAkkM2cuArN99JZVYEWTIJqg82HlC+BHNVS5Ot0=";
-  };
-
-  yices-src = fetchurl {
-    url = "https://github.com/B-Lang-org/bsc/releases/download/${version}/yices-src-for-bsc-${version}.tar.gz";
-    sha256 = "sha256-pyEdCJvmgwOYPMZEtw7aro76tSn/Y/2GcKTyARmIh4E=";
-  };
-
-  enableParallelBuilding = true;
-
-  outputs = [ "out" "doc" ];
-
-  # https://github.com/B-Lang-org/bsc/pull/278 is still applicable, but will probably not be applied as such
-  # there is work ongoing: https://github.com/B-Lang-org/bsc/issues/595 https://github.com/B-Lang-org/bsc/pull/600
-  patches = [ ./libstp_stub_makefile.patch ];
-
-  postUnpack = ''
-    tar -C $sourceRoot/ -xf ${yices-src}
-    chmod -R +rwX $sourceRoot/src/vendor/yices/v2.6/yices2
-  '';
-
-  preBuild = ''
-    patchShebangs \
-      src/Verilog/copy_module.pl \
-      src/comp/update-build-version.sh \
-      src/comp/update-build-system.sh \
-      src/comp/wrapper.sh
-
-    substituteInPlace src/comp/Makefile \
-      --replace 'BINDDIR' 'BINDIR' \
-      --replace 'install-bsc install-bluetcl' 'install-bsc install-bluetcl $(UTILEXES) install-utils'
-
-    # allow running bsc to bootstrap
-    export LD_LIBRARY_PATH=$PWD/inst/lib/SAT
-
-    # use more cores for GHC building, 44 causes heap overflows in ghc, and
-    # there is not much speedup after 8..
-    if [[ $NIX_BUILD_CORES -gt 8 ]] ; then export GHCJOBS=8; else export GHCJOBS=$NIX_BUILD_CORES; fi
-  '';
-
-  buildInputs = yices.buildInputs ++ [
-    fontconfig
-    libX11 # tcltk
-    tcl
-    tk
-    which
-    xorg.libXft
-    zlib
-  ];
-
-  nativeBuildInputs = [
-    automake
-    autoconf
-    asciidoctor
-    bison
-    flex
-    ghcWithPackages
-    perl
-    pkg-config
-    texliveFull
-  ];
-
-  makeFlags = [
-    "release"
-    "NO_DEPS_CHECKS=1" # skip the subrepo check (this deriviation uses yices-src instead of the subrepo)
-    "NOGIT=1" # https://github.com/B-Lang-org/bsc/issues/12
-    "LDCONFIG=ldconfig" # https://github.com/B-Lang-org/bsc/pull/43
-    "STP_STUB=1" # uses yices as a SMT solver and stub out STP
-  ];
-
-  doCheck = true;
-
-  nativeCheckInputs = [
-    gmp-static
-    iverilog
-  ];
-
-  checkTarget = "check-smoke"; # this is the shortest check but "check-suite" tests much more
-
-  installPhase = ''
-    mkdir -p $out
-    mv inst/bin $out
-    mv inst/lib $out
-
-    # fragile, I know..
-    mkdir -p $doc/share/doc/bsc
-    mv inst/README $doc/share/doc/bsc
-    mv inst/ReleaseNotes.* $doc/share/doc/bsc
-    mv inst/doc/*.pdf $doc/share/doc/bsc
-  '';
-
-  meta = {
-    description = "Toolchain for the Bluespec Hardware Definition Language";
-    homepage = "https://github.com/B-Lang-org/bsc";
-    license = lib.licenses.bsd3;
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "bsc";
-    # darwin fails at https://github.com/B-Lang-org/bsc/pull/35#issuecomment-583731562
-    # aarch64 fails, as GHC fails with "ghc: could not execute: opt"
-    maintainers = with lib.maintainers; [ jcumming thoughtpolice ];
-  };
-}
diff --git a/pkgs/development/compilers/bluespec/libstp_stub_makefile.patch b/pkgs/development/compilers/bluespec/libstp_stub_makefile.patch
deleted file mode 100644
index c714afc670c5..000000000000
--- a/pkgs/development/compilers/bluespec/libstp_stub_makefile.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-diff -ru bsc-orig/src/vendor/stp/Makefile bsc-new/src/vendor/stp/Makefile
---- bsc-orig/src/vendor/stp/Makefile	1969-12-31 16:00:01.000000000 -0800
-+++ bsc-new/src/vendor/stp/Makefile	2020-11-12 17:42:40.115143035 -0800
-@@ -9,12 +9,13 @@
- SRC = src
- else
- SRC = src_stub
-+SNAME += lib/libstp_stub.so
- endif
- 
- ifeq ($(OSTYPE), Darwin)
--SNAME=libstp.dylib
-+SNAME = lib/libstp.dylib
- else
--SNAME=libstp.so.1
-+SNAME += lib/libstp.so.1
- endif
- 
- all: install
-@@ -23,7 +24,7 @@
- 	$(MAKE) -C $(SRC) install
- 	ln -fsn HaskellIfc include_hs
- 	install -m 755 -d $(PREFIX)/lib/SAT
--	install -m 644 lib/$(SNAME) $(PREFIX)/lib/SAT
-+	install -m 644 $(SNAME) $(PREFIX)/lib/SAT
- 
- clean:
- 	$(MAKE) -C $(SRC) clean
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a80d2fc17fa1..0ccffaba4db3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14319,7 +14319,7 @@ with pkgs;
     inherit (python3Packages) filecheck;
   };
 
-  bluespec = callPackage ../development/compilers/bluespec {
+  bluespec = callPackage ../by-name/bl/bluespec/package.nix {
     gmp-static = gmp.override { withStatic = true; };
   };
 
