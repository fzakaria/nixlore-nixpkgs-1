From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] treewide: migrate guile-modules to by-name
Date: Fri, 04 Oct 2024 12:36:17 +0000
Message-ID: <346423.patch.f8868113522f@nixpkgs.nixlore.dev>
In-Reply-To: <346423@nixpkgs.nixlore.dev>
References: <346423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346423/commits/f8868113522f28296568a5430e730b35e87e8f8b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-commonmark/package.nix  | 44 +++++++++++++
 pkgs/by-name/gu/guile-config/package.nix      | 29 ++++++++
 pkgs/by-name/gu/guile-fibers/package.nix      | 47 +++++++++++++
 pkgs/by-name/gu/guile-gcrypt/package.nix      | 46 +++++++++++++
 pkgs/by-name/gu/guile-git/package.nix         | 50 ++++++++++++++
 pkgs/by-name/gu/guile-gnutls/package.nix      | 53 +++++++++++++++
 pkgs/by-name/gu/guile-json/package.nix        | 35 ++++++++++
 pkgs/by-name/gu/guile-lib/package.nix         | 59 +++++++++++++++++
 pkgs/by-name/gu/guile-ncurses/package.nix     | 60 +++++++++++++++++
 pkgs/by-name/gu/guile-opengl/package.nix      | 29 ++++++++
 pkgs/by-name/gu/guile-reader/package.nix      | 54 +++++++++++++++
 pkgs/by-name/gu/guile-sdl2/package.nix        | 52 +++++++++++++++
 pkgs/by-name/gu/guile-ssh/package.nix         | 66 +++++++++++++++++++
 .../guile-commonmark/default.nix              | 44 -------------
 .../guile-modules/guile-config/default.nix    | 29 --------
 .../guile-modules/guile-fibers/default.nix    | 47 -------------
 .../guile-modules/guile-gcrypt/default.nix    | 46 -------------
 .../guile-modules/guile-git/default.nix       | 50 --------------
 .../guile-modules/guile-gnutls/default.nix    | 53 ---------------
 .../guile-modules/guile-json/default.nix      | 35 ----------
 .../guile-modules/guile-lib/default.nix       | 59 -----------------
 .../guile-modules/guile-ncurses/default.nix   | 60 -----------------
 .../guile-modules/guile-opengl/default.nix    | 29 --------
 .../guile-modules/guile-reader/default.nix    | 54 ---------------
 .../guile-modules/guile-sdl2/default.nix      | 52 ---------------
 .../guile-modules/guile-ssh/default.nix       | 66 -------------------
 pkgs/top-level/all-packages.nix               | 26 --------
 27 files changed, 624 insertions(+), 650 deletions(-)
 create mode 100644 pkgs/by-name/gu/guile-commonmark/package.nix
 create mode 100644 pkgs/by-name/gu/guile-config/package.nix
 create mode 100644 pkgs/by-name/gu/guile-fibers/package.nix
 create mode 100644 pkgs/by-name/gu/guile-gcrypt/package.nix
 create mode 100644 pkgs/by-name/gu/guile-git/package.nix
 create mode 100644 pkgs/by-name/gu/guile-gnutls/package.nix
 create mode 100644 pkgs/by-name/gu/guile-json/package.nix
 create mode 100644 pkgs/by-name/gu/guile-lib/package.nix
 create mode 100644 pkgs/by-name/gu/guile-ncurses/package.nix
 create mode 100644 pkgs/by-name/gu/guile-opengl/package.nix
 create mode 100644 pkgs/by-name/gu/guile-reader/package.nix
 create mode 100644 pkgs/by-name/gu/guile-sdl2/package.nix
 create mode 100644 pkgs/by-name/gu/guile-ssh/package.nix
 delete mode 100644 pkgs/development/guile-modules/guile-commonmark/default.nix
 delete mode 100644 pkgs/development/guile-modules/guile-config/default.nix
 delete mode 100644 pkgs/development/guile-modules/guile-fibers/default.nix
 delete mode 100644 pkgs/development/guile-modules/guile-gcrypt/default.nix
 delete mode 100644 pkgs/development/guile-modules/guile-git/default.nix
 delete mode 100644 pkgs/development/guile-modules/guile-gnutls/default.nix
 delete mode 100644 pkgs/development/guile-modules/guile-json/default.nix
 delete mode 100644 pkgs/development/guile-modules/guile-lib/default.nix
 delete mode 100644 pkgs/development/guile-modules/guile-ncurses/default.nix
 delete mode 100644 pkgs/development/guile-modules/guile-opengl/default.nix
 delete mode 100644 pkgs/development/guile-modules/guile-reader/default.nix
 delete mode 100644 pkgs/development/guile-modules/guile-sdl2/default.nix
 delete mode 100644 pkgs/development/guile-modules/guile-ssh/default.nix

diff --git a/pkgs/by-name/gu/guile-commonmark/package.nix b/pkgs/by-name/gu/guile-commonmark/package.nix
new file mode 100644
index 000000000000..c103635d37af
--- /dev/null
+++ b/pkgs/by-name/gu/guile-commonmark/package.nix
@@ -0,0 +1,44 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, guile
+, pkg-config
+, texinfo
+}:
+
+stdenv.mkDerivation {
+  pname = "guile-commonmark";
+  version = "unstable-2020-04-30";
+
+  src = fetchFromGitHub {
+    owner = "OrangeShark";
+    repo = "guile-commonmark";
+    rev = "538ffea25ca69d9f3ee17033534ba03cc27ba468";
+    hash = "sha256-9cA7iQ/GGEx+HwsdAxKC3IssqkT/Yg8ZxaiIprS5VuI=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    texinfo # for makeinfo
+  ];
+  buildInputs = [
+    guile
+  ];
+
+  # https://github.com/OrangeShark/guile-commonmark/issues/20
+  doCheck = false;
+
+  makeFlags = [
+    "GUILE_AUTO_COMPILE=0"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/OrangeShark/guile-commonmark";
+    description = "Implementation of CommonMark for Guile";
+    license = licenses.lgpl3Plus;
+    maintainers = with maintainers; [ AndersonTorres ];
+    platforms = guile.meta.platforms;
+  };
+}
diff --git a/pkgs/by-name/gu/guile-config/package.nix b/pkgs/by-name/gu/guile-config/package.nix
new file mode 100644
index 000000000000..d0fe7be0c87e
--- /dev/null
+++ b/pkgs/by-name/gu/guile-config/package.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, fetchFromGitLab, autoreconfHook, pkg-config, texinfo, guile }:
+
+stdenv.mkDerivation rec {
+  pname = "guile-config";
+  version = "0.5.1";
+
+  src = fetchFromGitLab {
+    owner = "a-sassmannshausen";
+    repo = "guile-config";
+    rev = version;
+    hash = "sha256-n4ukGCyIx5G1ITfKSqS6FGJ6dnDBsyxXKSFNi81E4Gg=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkg-config texinfo ];
+
+  buildInputs = [ guile ];
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Configuration management library for GNU Guile";
+    homepage = "https://gitlab.com/a-sassmannshausen/guile-config";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ sikmir ];
+    platforms = guile.meta.platforms;
+  };
+}
diff --git a/pkgs/by-name/gu/guile-fibers/package.nix b/pkgs/by-name/gu/guile-fibers/package.nix
new file mode 100644
index 000000000000..c5b9b07a6124
--- /dev/null
+++ b/pkgs/by-name/gu/guile-fibers/package.nix
@@ -0,0 +1,47 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, guile
+, libevent
+, pkg-config
+, texinfo
+}:
+
+stdenv.mkDerivation rec {
+  pname = "guile-fibers";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    owner = "wingo";
+    repo = "fibers";
+    rev = "v${version}";
+    hash = "sha256-jJKA5JEHsmqQ/IKb1aNmOtoVaGKNjcgTKyo5VCiJbXM=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    guile
+    pkg-config
+    texinfo # for makeinfo
+  ];
+
+  buildInputs = [
+    guile
+    libevent
+  ];
+
+  makeFlags = [
+    "GUILE_AUTO_COMPILE=0"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/wingo/fibers";
+    description = "Concurrent ML-like concurrency for Guile";
+    license = licenses.lgpl3Plus;
+    maintainers = with maintainers; [ vyp ];
+    platforms = guile.meta.platforms;
+  };
+}
diff --git a/pkgs/by-name/gu/guile-gcrypt/package.nix b/pkgs/by-name/gu/guile-gcrypt/package.nix
new file mode 100644
index 000000000000..3b6aa220ae92
--- /dev/null
+++ b/pkgs/by-name/gu/guile-gcrypt/package.nix
@@ -0,0 +1,46 @@
+{ lib
+, stdenv
+, fetchFromGitea
+, guile
+, libgcrypt
+, autoreconfHook
+, pkg-config
+, texinfo
+}:
+
+stdenv.mkDerivation rec {
+  pname = "guile-gcrypt";
+  version = "0.4.0";
+
+  src = fetchFromGitea {
+    domain = "notabug.org";
+    owner = "cwebber";
+    repo = "guile-gcrypt";
+    rev = "v${version}";
+    hash = "sha256-vbm31EsOJiMeTs2tu5KPXckxPcAQbi3/PGJ5EHCC5VQ=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    autoreconfHook guile libgcrypt pkg-config texinfo
+  ];
+  buildInputs = [
+    guile
+  ];
+  propagatedBuildInputs = [
+    libgcrypt
+  ];
+  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
+  doCheck = true;
+
+  # In procedure bytevector-u8-ref: Argument 2 out of range
+  dontStrip = stdenv.hostPlatform.isDarwin;
+
+  meta = with lib; {
+    description = "Bindings to Libgcrypt for GNU Guile";
+    homepage = "https://notabug.org/cwebber/guile-gcrypt";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ ethancedwards8 ];
+    platforms = guile.meta.platforms;
+  };
+}
diff --git a/pkgs/by-name/gu/guile-git/package.nix b/pkgs/by-name/gu/guile-git/package.nix
new file mode 100644
index 000000000000..f092238929bf
--- /dev/null
+++ b/pkgs/by-name/gu/guile-git/package.nix
@@ -0,0 +1,50 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, guile
+, libgit2
+, scheme-bytestructures
+, autoreconfHook
+, pkg-config
+, texinfo
+}:
+
+stdenv.mkDerivation rec {
+  pname = "guile-git";
+  version = "0.8.0";
+
+  src = fetchFromGitLab {
+    owner = "guile-git";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-EZ2uGyk1K2YCl/U7EzTKri6CEe8CGDRy4pNRVjp7ZZY=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    autoreconfHook guile pkg-config texinfo
+  ];
+  buildInputs = [
+    guile
+  ];
+  propagatedBuildInputs = [
+    libgit2 scheme-bytestructures
+  ];
+  doCheck = !stdenv.hostPlatform.isDarwin;
+  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
+
+  enableParallelBuilding = true;
+
+  # Skipping proxy tests since it requires network access.
+  postConfigure = ''
+    sed -i -e '94i (test-skip 1)' ./tests/proxy.scm
+  '';
+
+  meta = with lib; {
+    description = "Bindings to Libgit2 for GNU Guile";
+    homepage = "https://gitlab.com/guile-git/guile-git";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ ethancedwards8 ];
+    platforms = guile.meta.platforms;
+  };
+}
diff --git a/pkgs/by-name/gu/guile-gnutls/package.nix b/pkgs/by-name/gu/guile-gnutls/package.nix
new file mode 100644
index 000000000000..952d2558d050
--- /dev/null
+++ b/pkgs/by-name/gu/guile-gnutls/package.nix
@@ -0,0 +1,53 @@
+{ lib
+, stdenv
+, fetchurl
+, buildPackages
+, gnutls
+, guile
+, libtool
+, pkg-config
+, texinfo
+}:
+
+stdenv.mkDerivation rec {
+  pname = "guile-gnutls";
+  version = "4.0.0";
+
+  src = fetchurl {
+    url = "mirror://gnu/gnutls/guile-gnutls-${version}.tar.gz";
+    hash = "sha256-W0y5JgMgduw0a7XAvA0CMflo/g9WWRPMFpNLt5Ovsjk=";
+  };
+
+  strictDeps = true;
+
+  depsBuildBuild = [
+    buildPackages.stdenv.cc
+  ];
+
+  nativeBuildInputs = [
+    gnutls
+    guile
+    libtool
+    texinfo
+    pkg-config
+  ];
+
+  buildInputs = [
+    gnutls
+    guile
+  ];
+
+  configureFlags = [
+    "--with-guile-site-dir=${builtins.placeholder "out"}/${guile.siteDir}"
+    "--with-guile-site-ccache-dir=${builtins.placeholder "out"}/${guile.siteCcacheDir}"
+    "--with-guile-extension-dir=${builtins.placeholder "out"}/lib/guile/${guile.effectiveVersion}/extensions"
+  ];
+
+  meta = with lib; {
+    homepage = "https://gitlab.com/gnutls/guile/";
+    description = "Guile bindings for GnuTLS library";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ foo-dogsquared ];
+    platforms = guile.meta.platforms;
+  };
+}
diff --git a/pkgs/by-name/gu/guile-json/package.nix b/pkgs/by-name/gu/guile-json/package.nix
new file mode 100644
index 000000000000..cb34e22e6237
--- /dev/null
+++ b/pkgs/by-name/gu/guile-json/package.nix
@@ -0,0 +1,35 @@
+{ lib
+, stdenv
+, fetchurl
+, guile
+, texinfo
+, pkg-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "guile-json";
+  version = "4.7.3";
+
+  src = fetchurl {
+    url = "mirror://savannah/guile-json/${pname}-${version}.tar.gz";
+    sha256 = "sha256-OLoEjtKdEvBbMsWy+3pReVxEi0HkA6Kxty/wA1gX84g=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    guile pkg-config texinfo
+  ];
+  buildInputs = [
+    guile
+  ];
+  doCheck = true;
+  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
+
+  meta = with lib; {
+    description = "JSON Bindings for GNU Guile";
+    homepage = "https://savannah.nongnu.org/projects/guile-json";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ ethancedwards8 ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/by-name/gu/guile-lib/package.nix b/pkgs/by-name/gu/guile-lib/package.nix
new file mode 100644
index 000000000000..5143c959ccd5
--- /dev/null
+++ b/pkgs/by-name/gu/guile-lib/package.nix
@@ -0,0 +1,59 @@
+{ lib
+, stdenv
+, fetchurl
+, autoreconfHook
+, guile
+, pkg-config
+, texinfo
+}:
+
+stdenv.mkDerivation rec {
+  pname = "guile-lib";
+  version = "0.2.8.1";
+
+  src = fetchurl {
+    url = "mirror://savannah/${pname}/${pname}-${version}.tar.gz";
+    hash = "sha256-E3TC2Dnmoz0ZDNHavZx/h3U/g4T1W4ZvPhQhVcIrSbE=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    autoreconfHook
+    guile
+    pkg-config
+  ];
+  buildInputs = [
+    guile
+    texinfo
+  ];
+
+  postPatch = ''
+    substituteInPlace configure.ac \
+      --replace 'SITEDIR="$datadir/guile-lib"' 'SITEDIR=$datadir/guile/site/$GUILE_EFFECTIVE_VERSION' \
+      --replace 'SITECCACHEDIR="$libdir/guile-lib/guile/$GUILE_EFFECTIVE_VERSION/site-ccache"' 'SITECCACHEDIR="$libdir/guile/$GUILE_EFFECTIVE_VERSION/site-ccache"'
+  '';
+
+  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
+
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  preCheck = ''
+    # Make `libgcc_s.so' visible for `pthread_cancel'.
+    export LD_LIBRARY_PATH=\
+    "$(dirname $(echo ${stdenv.cc.cc.lib}/lib*/libgcc_s.so))''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH"
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.nongnu.org/guile-lib/";
+    description = "Collection of useful Guile Scheme modules";
+    longDescription = ''
+      guile-lib is intended as an accumulation place for pure-scheme Guile
+      modules, allowing for people to cooperate integrating their generic Guile
+      modules into a coherent library.  Think "a down-scaled, limited-scope CPAN
+      for Guile".
+    '';
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ vyp foo-dogsquared ];
+    platforms = guile.meta.platforms;
+  };
+}
diff --git a/pkgs/by-name/gu/guile-ncurses/package.nix b/pkgs/by-name/gu/guile-ncurses/package.nix
new file mode 100644
index 000000000000..e20da1d9f98c
--- /dev/null
+++ b/pkgs/by-name/gu/guile-ncurses/package.nix
@@ -0,0 +1,60 @@
+{ lib
+, stdenv
+, fetchurl
+, pkg-config
+, guile
+, libffi
+, ncurses
+}:
+
+stdenv.mkDerivation rec {
+  pname = "guile-ncurses";
+  version = "3.1";
+
+  src = fetchurl {
+    url = "mirror://gnu/${pname}/${pname}-${version}.tar.gz";
+    hash = "sha256-7onozq/Kud0O8/wazJsQ9NIbpLJW0ynYQtYYPmP41zM=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+  buildInputs = [
+    guile
+    libffi
+    ncurses
+  ];
+
+  configureFlags = [
+    "--with-gnu-filesystem-hierarchy"
+  ];
+
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+  };
+
+  postFixup = ''
+    for f in $out/${guile.siteDir}/ncurses/**.scm; do \
+      substituteInPlace $f \
+        --replace "libguile-ncurses" "$out/lib/guile/${guile.effectiveVersion}/libguile-ncurses"; \
+    done
+  '';
+
+  # XXX: 1 of 65 tests failed.
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://www.gnu.org/software/guile-ncurses/";
+    description = "Scheme interface to the NCurses libraries";
+    mainProgram = "guile-ncurses-shell";
+    longDescription = ''
+      GNU Guile-Ncurses is a library for the Guile Scheme interpreter that
+      provides functions for creating text user interfaces.  The text user
+      interface functionality is built on the ncurses libraries: curses, form,
+      panel, and menu.
+    '';
+    license = licenses.lgpl3Plus;
+    maintainers = with maintainers; [ vyp ];
+    platforms = guile.meta.platforms;
+  };
+}
diff --git a/pkgs/by-name/gu/guile-opengl/package.nix b/pkgs/by-name/gu/guile-opengl/package.nix
new file mode 100644
index 000000000000..efbb23cf71f5
--- /dev/null
+++ b/pkgs/by-name/gu/guile-opengl/package.nix
@@ -0,0 +1,29 @@
+{ lib
+, stdenv
+, fetchurl
+, guile
+, pkg-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "guile-opengl";
+  version = "0.2.0";
+
+  src = fetchurl {
+    url = "mirror://gnu/${pname}/${pname}-${version}.tar.gz";
+    hash = "sha256-uPCH7CiCPQmfuELDupQQS7BPqecIFmSHpHGYnhwXbGU=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    guile
+  ];
+
+  meta = with lib; {
+    homepage = "https://www.gnu.org/software/guile-opengl/";
+    description = "Guile bindings for the OpenGL graphics API";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ vyp ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/gu/guile-reader/package.nix b/pkgs/by-name/gu/guile-reader/package.nix
new file mode 100644
index 000000000000..2a9d20f9aefa
--- /dev/null
+++ b/pkgs/by-name/gu/guile-reader/package.nix
@@ -0,0 +1,54 @@
+{ lib
+, stdenv
+, fetchurl
+, gperf
+, guile
+, guile-lib
+, libffi
+, pkg-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "guile-reader";
+  version = "0.6.3";
+
+  src = fetchurl {
+    url = "http://download.savannah.nongnu.org/releases/${pname}/${pname}-${version}.tar.gz";
+    hash = "sha256-OMK0ROrbuMDKt42QpE7D6/9CvUEMW4SpEBjO5+tk0rs=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+  buildInputs = [
+    gperf
+    guile
+    guile-lib
+    libffi
+  ];
+
+  env = {
+    GUILE_SITE = "${guile-lib}/${guile.siteDir}";
+  } // lib.optionalAttrs stdenv.cc.isClang {
+    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+  };
+
+  configureFlags = [ "--with-guilemoduledir=$(out)/${guile.siteDir}" ];
+
+  meta = with lib; {
+    homepage = "https://www.nongnu.org/guile-reader/";
+    description = "Simple framework for building readers for GNU Guile";
+    longDescription = ''
+       Guile-Reader is a simple framework for building readers for GNU Guile.
+
+       The idea is to make it easy to build procedures that extend Guile's read
+       procedure. Readers supporting various syntax variants can easily be
+       written, possibly by re-using existing "token readers" of a standard
+       Scheme readers. For example, it is used to implement Skribilo's
+       R5RS-derived document syntax.
+    '';
+    license = licenses.lgpl3Plus;
+    maintainers = with maintainers; [ AndersonTorres ];
+    platforms = guile.meta.platforms;
+  };
+}
diff --git a/pkgs/by-name/gu/guile-sdl2/package.nix b/pkgs/by-name/gu/guile-sdl2/package.nix
new file mode 100644
index 000000000000..0ae8424b597d
--- /dev/null
+++ b/pkgs/by-name/gu/guile-sdl2/package.nix
@@ -0,0 +1,52 @@
+{ lib
+, stdenv
+, fetchurl
+, SDL2
+, SDL2_image
+, SDL2_mixer
+, SDL2_ttf
+, guile
+, libtool
+, pkg-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "guile-sdl2";
+  version = "0.8.0";
+
+  src = fetchurl {
+    url = "https://files.dthompson.us/${pname}/${pname}-${version}.tar.gz";
+    hash = "sha256-V/XrpFrqOxS5mAphtIt2e3ewflK+HdLFEqOmix98p+w=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    libtool
+  ];
+  buildInputs = [
+    SDL2
+    SDL2_image
+    SDL2_mixer
+    SDL2_ttf
+    guile
+  ];
+
+  configureFlags = [
+    "--with-libsdl2-image-prefix=${SDL2_image}"
+    "--with-libsdl2-mixer-prefix=${SDL2_mixer}"
+    "--with-libsdl2-prefix=${SDL2}"
+    "--with-libsdl2-ttf-prefix=${SDL2_ttf}"
+  ];
+
+  makeFlags = [
+    "GUILE_AUTO_COMPILE=0"
+  ];
+
+  meta = with lib; {
+    homepage = "https://dthompson.us/projects/guile-sdl2.html";
+    description = "Bindings to SDL2 for GNU Guile";
+    license = licenses.lgpl3Plus;
+    maintainers = with maintainers; [ seppeljordan vyp ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/by-name/gu/guile-ssh/package.nix b/pkgs/by-name/gu/guile-ssh/package.nix
new file mode 100644
index 000000000000..ad3a8c547442
--- /dev/null
+++ b/pkgs/by-name/gu/guile-ssh/package.nix
@@ -0,0 +1,66 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, guile
+, libssh
+, autoreconfHook
+, pkg-config
+, texinfo
+, which
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "guile-ssh";
+  version = "0.16.3";
+
+  src = fetchFromGitHub {
+    owner = "artyom-poptsov";
+    repo = "guile-ssh";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-P29U88QrCjoyl/wdTPZbiMoykd/v6ul6CW/IJn9UAyw=";
+  };
+
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/artyom-poptsov/guile-ssh/pull/31/commits/38636c978f257d5228cd065837becabf5da16854.patch";
+      hash = "sha256-J+TDgdjihKoEjhbeH+BzqrHhjpVlGdscRj3L/GAFgKg=";
+    })
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    guile
+    pkg-config
+    texinfo
+    which
+  ];
+
+  buildInputs = [
+    guile
+  ];
+
+  propagatedBuildInputs = [
+    libssh
+  ];
+
+  enableParallelBuilding = true;
+
+  # FAIL: server-client.scm
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  postInstall = ''
+    mv $out/bin/*.scm $out/share/guile-ssh
+    rmdir $out/bin
+  '';
+
+  meta = with lib; {
+    description = "Bindings to Libssh for GNU Guile";
+    homepage = "https://github.com/artyom-poptsov/guile-ssh";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ ethancedwards8 foo-dogsquared ];
+    platforms = guile.meta.platforms;
+  };
+})
diff --git a/pkgs/development/guile-modules/guile-commonmark/default.nix b/pkgs/development/guile-modules/guile-commonmark/default.nix
deleted file mode 100644
index c103635d37af..000000000000
--- a/pkgs/development/guile-modules/guile-commonmark/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, guile
-, pkg-config
-, texinfo
-}:
-
-stdenv.mkDerivation {
-  pname = "guile-commonmark";
-  version = "unstable-2020-04-30";
-
-  src = fetchFromGitHub {
-    owner = "OrangeShark";
-    repo = "guile-commonmark";
-    rev = "538ffea25ca69d9f3ee17033534ba03cc27ba468";
-    hash = "sha256-9cA7iQ/GGEx+HwsdAxKC3IssqkT/Yg8ZxaiIprS5VuI=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    texinfo # for makeinfo
-  ];
-  buildInputs = [
-    guile
-  ];
-
-  # https://github.com/OrangeShark/guile-commonmark/issues/20
-  doCheck = false;
-
-  makeFlags = [
-    "GUILE_AUTO_COMPILE=0"
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/OrangeShark/guile-commonmark";
-    description = "Implementation of CommonMark for Guile";
-    license = licenses.lgpl3Plus;
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = guile.meta.platforms;
-  };
-}
diff --git a/pkgs/development/guile-modules/guile-config/default.nix b/pkgs/development/guile-modules/guile-config/default.nix
deleted file mode 100644
index d0fe7be0c87e..000000000000
--- a/pkgs/development/guile-modules/guile-config/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, stdenv, fetchFromGitLab, autoreconfHook, pkg-config, texinfo, guile }:
-
-stdenv.mkDerivation rec {
-  pname = "guile-config";
-  version = "0.5.1";
-
-  src = fetchFromGitLab {
-    owner = "a-sassmannshausen";
-    repo = "guile-config";
-    rev = version;
-    hash = "sha256-n4ukGCyIx5G1ITfKSqS6FGJ6dnDBsyxXKSFNi81E4Gg=";
-  };
-
-  nativeBuildInputs = [ autoreconfHook pkg-config texinfo ];
-
-  buildInputs = [ guile ];
-
-  enableParallelBuilding = true;
-
-  doCheck = true;
-
-  meta = with lib; {
-    description = "Configuration management library for GNU Guile";
-    homepage = "https://gitlab.com/a-sassmannshausen/guile-config";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = guile.meta.platforms;
-  };
-}
diff --git a/pkgs/development/guile-modules/guile-fibers/default.nix b/pkgs/development/guile-modules/guile-fibers/default.nix
deleted file mode 100644
index c5b9b07a6124..000000000000
--- a/pkgs/development/guile-modules/guile-fibers/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, guile
-, libevent
-, pkg-config
-, texinfo
-}:
-
-stdenv.mkDerivation rec {
-  pname = "guile-fibers";
-  version = "1.3.1";
-
-  src = fetchFromGitHub {
-    owner = "wingo";
-    repo = "fibers";
-    rev = "v${version}";
-    hash = "sha256-jJKA5JEHsmqQ/IKb1aNmOtoVaGKNjcgTKyo5VCiJbXM=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    autoreconfHook
-    guile
-    pkg-config
-    texinfo # for makeinfo
-  ];
-
-  buildInputs = [
-    guile
-    libevent
-  ];
-
-  makeFlags = [
-    "GUILE_AUTO_COMPILE=0"
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/wingo/fibers";
-    description = "Concurrent ML-like concurrency for Guile";
-    license = licenses.lgpl3Plus;
-    maintainers = with maintainers; [ vyp ];
-    platforms = guile.meta.platforms;
-  };
-}
diff --git a/pkgs/development/guile-modules/guile-gcrypt/default.nix b/pkgs/development/guile-modules/guile-gcrypt/default.nix
deleted file mode 100644
index 3b6aa220ae92..000000000000
--- a/pkgs/development/guile-modules/guile-gcrypt/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitea
-, guile
-, libgcrypt
-, autoreconfHook
-, pkg-config
-, texinfo
-}:
-
-stdenv.mkDerivation rec {
-  pname = "guile-gcrypt";
-  version = "0.4.0";
-
-  src = fetchFromGitea {
-    domain = "notabug.org";
-    owner = "cwebber";
-    repo = "guile-gcrypt";
-    rev = "v${version}";
-    hash = "sha256-vbm31EsOJiMeTs2tu5KPXckxPcAQbi3/PGJ5EHCC5VQ=";
-  };
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    autoreconfHook guile libgcrypt pkg-config texinfo
-  ];
-  buildInputs = [
-    guile
-  ];
-  propagatedBuildInputs = [
-    libgcrypt
-  ];
-  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
-  doCheck = true;
-
-  # In procedure bytevector-u8-ref: Argument 2 out of range
-  dontStrip = stdenv.hostPlatform.isDarwin;
-
-  meta = with lib; {
-    description = "Bindings to Libgcrypt for GNU Guile";
-    homepage = "https://notabug.org/cwebber/guile-gcrypt";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ethancedwards8 ];
-    platforms = guile.meta.platforms;
-  };
-}
diff --git a/pkgs/development/guile-modules/guile-git/default.nix b/pkgs/development/guile-modules/guile-git/default.nix
deleted file mode 100644
index f092238929bf..000000000000
--- a/pkgs/development/guile-modules/guile-git/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, guile
-, libgit2
-, scheme-bytestructures
-, autoreconfHook
-, pkg-config
-, texinfo
-}:
-
-stdenv.mkDerivation rec {
-  pname = "guile-git";
-  version = "0.8.0";
-
-  src = fetchFromGitLab {
-    owner = "guile-git";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-EZ2uGyk1K2YCl/U7EzTKri6CEe8CGDRy4pNRVjp7ZZY=";
-  };
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    autoreconfHook guile pkg-config texinfo
-  ];
-  buildInputs = [
-    guile
-  ];
-  propagatedBuildInputs = [
-    libgit2 scheme-bytestructures
-  ];
-  doCheck = !stdenv.hostPlatform.isDarwin;
-  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
-
-  enableParallelBuilding = true;
-
-  # Skipping proxy tests since it requires network access.
-  postConfigure = ''
-    sed -i -e '94i (test-skip 1)' ./tests/proxy.scm
-  '';
-
-  meta = with lib; {
-    description = "Bindings to Libgit2 for GNU Guile";
-    homepage = "https://gitlab.com/guile-git/guile-git";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ethancedwards8 ];
-    platforms = guile.meta.platforms;
-  };
-}
diff --git a/pkgs/development/guile-modules/guile-gnutls/default.nix b/pkgs/development/guile-modules/guile-gnutls/default.nix
deleted file mode 100644
index 952d2558d050..000000000000
--- a/pkgs/development/guile-modules/guile-gnutls/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, buildPackages
-, gnutls
-, guile
-, libtool
-, pkg-config
-, texinfo
-}:
-
-stdenv.mkDerivation rec {
-  pname = "guile-gnutls";
-  version = "4.0.0";
-
-  src = fetchurl {
-    url = "mirror://gnu/gnutls/guile-gnutls-${version}.tar.gz";
-    hash = "sha256-W0y5JgMgduw0a7XAvA0CMflo/g9WWRPMFpNLt5Ovsjk=";
-  };
-
-  strictDeps = true;
-
-  depsBuildBuild = [
-    buildPackages.stdenv.cc
-  ];
-
-  nativeBuildInputs = [
-    gnutls
-    guile
-    libtool
-    texinfo
-    pkg-config
-  ];
-
-  buildInputs = [
-    gnutls
-    guile
-  ];
-
-  configureFlags = [
-    "--with-guile-site-dir=${builtins.placeholder "out"}/${guile.siteDir}"
-    "--with-guile-site-ccache-dir=${builtins.placeholder "out"}/${guile.siteCcacheDir}"
-    "--with-guile-extension-dir=${builtins.placeholder "out"}/lib/guile/${guile.effectiveVersion}/extensions"
-  ];
-
-  meta = with lib; {
-    homepage = "https://gitlab.com/gnutls/guile/";
-    description = "Guile bindings for GnuTLS library";
-    license = licenses.lgpl21Plus;
-    maintainers = with maintainers; [ foo-dogsquared ];
-    platforms = guile.meta.platforms;
-  };
-}
diff --git a/pkgs/development/guile-modules/guile-json/default.nix b/pkgs/development/guile-modules/guile-json/default.nix
deleted file mode 100644
index cb34e22e6237..000000000000
--- a/pkgs/development/guile-modules/guile-json/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, guile
-, texinfo
-, pkg-config
-}:
-
-stdenv.mkDerivation rec {
-  pname = "guile-json";
-  version = "4.7.3";
-
-  src = fetchurl {
-    url = "mirror://savannah/guile-json/${pname}-${version}.tar.gz";
-    sha256 = "sha256-OLoEjtKdEvBbMsWy+3pReVxEi0HkA6Kxty/wA1gX84g=";
-  };
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    guile pkg-config texinfo
-  ];
-  buildInputs = [
-    guile
-  ];
-  doCheck = true;
-  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
-
-  meta = with lib; {
-    description = "JSON Bindings for GNU Guile";
-    homepage = "https://savannah.nongnu.org/projects/guile-json";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ethancedwards8 ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/development/guile-modules/guile-lib/default.nix b/pkgs/development/guile-modules/guile-lib/default.nix
deleted file mode 100644
index 5143c959ccd5..000000000000
--- a/pkgs/development/guile-modules/guile-lib/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, autoreconfHook
-, guile
-, pkg-config
-, texinfo
-}:
-
-stdenv.mkDerivation rec {
-  pname = "guile-lib";
-  version = "0.2.8.1";
-
-  src = fetchurl {
-    url = "mirror://savannah/${pname}/${pname}-${version}.tar.gz";
-    hash = "sha256-E3TC2Dnmoz0ZDNHavZx/h3U/g4T1W4ZvPhQhVcIrSbE=";
-  };
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    autoreconfHook
-    guile
-    pkg-config
-  ];
-  buildInputs = [
-    guile
-    texinfo
-  ];
-
-  postPatch = ''
-    substituteInPlace configure.ac \
-      --replace 'SITEDIR="$datadir/guile-lib"' 'SITEDIR=$datadir/guile/site/$GUILE_EFFECTIVE_VERSION' \
-      --replace 'SITECCACHEDIR="$libdir/guile-lib/guile/$GUILE_EFFECTIVE_VERSION/site-ccache"' 'SITECCACHEDIR="$libdir/guile/$GUILE_EFFECTIVE_VERSION/site-ccache"'
-  '';
-
-  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
-
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  preCheck = ''
-    # Make `libgcc_s.so' visible for `pthread_cancel'.
-    export LD_LIBRARY_PATH=\
-    "$(dirname $(echo ${stdenv.cc.cc.lib}/lib*/libgcc_s.so))''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH"
-  '';
-
-  meta = with lib; {
-    homepage = "https://www.nongnu.org/guile-lib/";
-    description = "Collection of useful Guile Scheme modules";
-    longDescription = ''
-      guile-lib is intended as an accumulation place for pure-scheme Guile
-      modules, allowing for people to cooperate integrating their generic Guile
-      modules into a coherent library.  Think "a down-scaled, limited-scope CPAN
-      for Guile".
-    '';
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ vyp foo-dogsquared ];
-    platforms = guile.meta.platforms;
-  };
-}
diff --git a/pkgs/development/guile-modules/guile-ncurses/default.nix b/pkgs/development/guile-modules/guile-ncurses/default.nix
deleted file mode 100644
index e20da1d9f98c..000000000000
--- a/pkgs/development/guile-modules/guile-ncurses/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, pkg-config
-, guile
-, libffi
-, ncurses
-}:
-
-stdenv.mkDerivation rec {
-  pname = "guile-ncurses";
-  version = "3.1";
-
-  src = fetchurl {
-    url = "mirror://gnu/${pname}/${pname}-${version}.tar.gz";
-    hash = "sha256-7onozq/Kud0O8/wazJsQ9NIbpLJW0ynYQtYYPmP41zM=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-  buildInputs = [
-    guile
-    libffi
-    ncurses
-  ];
-
-  configureFlags = [
-    "--with-gnu-filesystem-hierarchy"
-  ];
-
-  env = lib.optionalAttrs stdenv.cc.isClang {
-    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
-  };
-
-  postFixup = ''
-    for f in $out/${guile.siteDir}/ncurses/**.scm; do \
-      substituteInPlace $f \
-        --replace "libguile-ncurses" "$out/lib/guile/${guile.effectiveVersion}/libguile-ncurses"; \
-    done
-  '';
-
-  # XXX: 1 of 65 tests failed.
-  doCheck = false;
-
-  meta = with lib; {
-    homepage = "https://www.gnu.org/software/guile-ncurses/";
-    description = "Scheme interface to the NCurses libraries";
-    mainProgram = "guile-ncurses-shell";
-    longDescription = ''
-      GNU Guile-Ncurses is a library for the Guile Scheme interpreter that
-      provides functions for creating text user interfaces.  The text user
-      interface functionality is built on the ncurses libraries: curses, form,
-      panel, and menu.
-    '';
-    license = licenses.lgpl3Plus;
-    maintainers = with maintainers; [ vyp ];
-    platforms = guile.meta.platforms;
-  };
-}
diff --git a/pkgs/development/guile-modules/guile-opengl/default.nix b/pkgs/development/guile-modules/guile-opengl/default.nix
deleted file mode 100644
index efbb23cf71f5..000000000000
--- a/pkgs/development/guile-modules/guile-opengl/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, guile
-, pkg-config
-}:
-
-stdenv.mkDerivation rec {
-  pname = "guile-opengl";
-  version = "0.2.0";
-
-  src = fetchurl {
-    url = "mirror://gnu/${pname}/${pname}-${version}.tar.gz";
-    hash = "sha256-uPCH7CiCPQmfuELDupQQS7BPqecIFmSHpHGYnhwXbGU=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    guile
-  ];
-
-  meta = with lib; {
-    homepage = "https://www.gnu.org/software/guile-opengl/";
-    description = "Guile bindings for the OpenGL graphics API";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ vyp ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/development/guile-modules/guile-reader/default.nix b/pkgs/development/guile-modules/guile-reader/default.nix
deleted file mode 100644
index 2a9d20f9aefa..000000000000
--- a/pkgs/development/guile-modules/guile-reader/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, gperf
-, guile
-, guile-lib
-, libffi
-, pkg-config
-}:
-
-stdenv.mkDerivation rec {
-  pname = "guile-reader";
-  version = "0.6.3";
-
-  src = fetchurl {
-    url = "http://download.savannah.nongnu.org/releases/${pname}/${pname}-${version}.tar.gz";
-    hash = "sha256-OMK0ROrbuMDKt42QpE7D6/9CvUEMW4SpEBjO5+tk0rs=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-  buildInputs = [
-    gperf
-    guile
-    guile-lib
-    libffi
-  ];
-
-  env = {
-    GUILE_SITE = "${guile-lib}/${guile.siteDir}";
-  } // lib.optionalAttrs stdenv.cc.isClang {
-    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
-  };
-
-  configureFlags = [ "--with-guilemoduledir=$(out)/${guile.siteDir}" ];
-
-  meta = with lib; {
-    homepage = "https://www.nongnu.org/guile-reader/";
-    description = "Simple framework for building readers for GNU Guile";
-    longDescription = ''
-       Guile-Reader is a simple framework for building readers for GNU Guile.
-
-       The idea is to make it easy to build procedures that extend Guile's read
-       procedure. Readers supporting various syntax variants can easily be
-       written, possibly by re-using existing "token readers" of a standard
-       Scheme readers. For example, it is used to implement Skribilo's
-       R5RS-derived document syntax.
-    '';
-    license = licenses.lgpl3Plus;
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = guile.meta.platforms;
-  };
-}
diff --git a/pkgs/development/guile-modules/guile-sdl2/default.nix b/pkgs/development/guile-modules/guile-sdl2/default.nix
deleted file mode 100644
index 0ae8424b597d..000000000000
--- a/pkgs/development/guile-modules/guile-sdl2/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, SDL2
-, SDL2_image
-, SDL2_mixer
-, SDL2_ttf
-, guile
-, libtool
-, pkg-config
-}:
-
-stdenv.mkDerivation rec {
-  pname = "guile-sdl2";
-  version = "0.8.0";
-
-  src = fetchurl {
-    url = "https://files.dthompson.us/${pname}/${pname}-${version}.tar.gz";
-    hash = "sha256-V/XrpFrqOxS5mAphtIt2e3ewflK+HdLFEqOmix98p+w=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    libtool
-  ];
-  buildInputs = [
-    SDL2
-    SDL2_image
-    SDL2_mixer
-    SDL2_ttf
-    guile
-  ];
-
-  configureFlags = [
-    "--with-libsdl2-image-prefix=${SDL2_image}"
-    "--with-libsdl2-mixer-prefix=${SDL2_mixer}"
-    "--with-libsdl2-prefix=${SDL2}"
-    "--with-libsdl2-ttf-prefix=${SDL2_ttf}"
-  ];
-
-  makeFlags = [
-    "GUILE_AUTO_COMPILE=0"
-  ];
-
-  meta = with lib; {
-    homepage = "https://dthompson.us/projects/guile-sdl2.html";
-    description = "Bindings to SDL2 for GNU Guile";
-    license = licenses.lgpl3Plus;
-    maintainers = with maintainers; [ seppeljordan vyp ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/development/guile-modules/guile-ssh/default.nix b/pkgs/development/guile-modules/guile-ssh/default.nix
deleted file mode 100644
index ad3a8c547442..000000000000
--- a/pkgs/development/guile-modules/guile-ssh/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchpatch
-, guile
-, libssh
-, autoreconfHook
-, pkg-config
-, texinfo
-, which
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "guile-ssh";
-  version = "0.16.3";
-
-  src = fetchFromGitHub {
-    owner = "artyom-poptsov";
-    repo = "guile-ssh";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-P29U88QrCjoyl/wdTPZbiMoykd/v6ul6CW/IJn9UAyw=";
-  };
-
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/artyom-poptsov/guile-ssh/pull/31/commits/38636c978f257d5228cd065837becabf5da16854.patch";
-      hash = "sha256-J+TDgdjihKoEjhbeH+BzqrHhjpVlGdscRj3L/GAFgKg=";
-    })
-  ];
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    autoreconfHook
-    guile
-    pkg-config
-    texinfo
-    which
-  ];
-
-  buildInputs = [
-    guile
-  ];
-
-  propagatedBuildInputs = [
-    libssh
-  ];
-
-  enableParallelBuilding = true;
-
-  # FAIL: server-client.scm
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  postInstall = ''
-    mv $out/bin/*.scm $out/share/guile-ssh
-    rmdir $out/bin
-  '';
-
-  meta = with lib; {
-    description = "Bindings to Libssh for GNU Guile";
-    homepage = "https://github.com/artyom-poptsov/guile-ssh";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ethancedwards8 foo-dogsquared ];
-    platforms = guile.meta.platforms;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3f4a1c9de583..d5bf8fc51552 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16773,36 +16773,10 @@ with pkgs;
 
   guile = guile_3_0;
 
-  guile-commonmark = callPackage ../development/guile-modules/guile-commonmark { };
-
-  guile-config = callPackage ../development/guile-modules/guile-config { };
-
-  guile-fibers = callPackage ../development/guile-modules/guile-fibers { };
-
-  guile-gcrypt = callPackage ../development/guile-modules/guile-gcrypt { };
-
-  guile-git = callPackage ../development/guile-modules/guile-git { };
-
-  guile-gnutls = callPackage ../development/guile-modules/guile-gnutls { };
-
-  guile-json = callPackage ../development/guile-modules/guile-json { };
-
-  guile-lib = callPackage ../development/guile-modules/guile-lib { };
-
-  guile-ncurses = callPackage ../development/guile-modules/guile-ncurses { };
-
-  guile-opengl = callPackage ../development/guile-modules/guile-opengl { };
-
-  guile-reader = callPackage ../development/guile-modules/guile-reader { };
-
   guile-sdl = callPackage ../by-name/gu/guile-sdl/package.nix {
     guile = guile_2_2;
   };
 
-  guile-sdl2 = callPackage ../development/guile-modules/guile-sdl2 { };
-
-  guile-ssh = callPackage ../development/guile-modules/guile-ssh { };
-
   guile-xcb = callPackage ../by-name/gu/guile-xcb/package.nix {
     guile = guile_2_2;
   };
