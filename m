From: "Tethys Svensson" <freaken@freaken.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Implement custom binutils for pwntools
Date: Sat, 19 Oct 2024 19:44:46 +0000
Message-ID: <349847.patch.a66755c5bc69@nixpkgs.nixlore.dev>
In-Reply-To: <349847@nixpkgs.nixlore.dev>
References: <349847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349847/commits/a66755c5bc69800732aefcf2209117e94f9d486b
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pwntools/binutils.nix      | 85 +++++++++++++++++++
 .../python-modules/pwntools/default.nix       | 63 +++++++++++---
 pkgs/top-level/python-packages.nix            |  4 +-
 3 files changed, 139 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/development/python-modules/pwntools/binutils.nix

diff --git a/pkgs/development/python-modules/pwntools/binutils.nix b/pkgs/development/python-modules/pwntools/binutils.nix
new file mode 100644
index 000000000000..d569b6bd9bc0
--- /dev/null
+++ b/pkgs/development/python-modules/pwntools/binutils.nix
@@ -0,0 +1,85 @@
+{
+  stdenv,
+  binutils-unwrapped,
+  bison,
+  buildPackages,
+  fetchFromGitHub,
+  fetchurl,
+  gettext,
+  lib,
+  perl,
+  zlib,
+  texinfo,
+  targetArch,
+}:
+
+let
+  version = "2.43.1";
+  target = targetArch + "-unknown-linux-gnu";
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "binutils-cross-" + targetArch;
+  inherit version;
+
+  src = binutils-unwrapped.src;
+
+  strictDeps = true;
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+  nativeBuildInputs = [
+    texinfo
+    bison
+    perl
+  ];
+
+  buildInputs = [
+    zlib
+    gettext
+  ];
+
+  configureFlags = [
+    "--enable-64-bit-bfd"
+    "--with-system-zlib"
+
+    "--disable-werror"
+
+    # force target prefix. Some versions of binutils will make it empty if
+    # `--host` and `--target` are too close, even if Nixpkgs thinks the
+    # platforms are different (e.g. because not all the info makes the
+    # `config`). Other versions of binutils will always prefix if `--target` is
+    # passed, even if `--host` and `--target` are the same. The easiest thing
+    # for us to do is not leave it to chance, and force the program prefix to be
+    # what we want it to be.
+    "--program-prefix=${target}-"
+
+    # Unconditionally disable:
+    # - musl target needs porting: https://sourceware.org/PR29477
+    "--disable-gprofng"
+
+    "--target=${target}"
+
+    "--disable-static"
+    "--disable-multilib"
+    "--disable-werror"
+    "--disable-nls"
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Tools for manipulating binaries (linker, assembler, etc.)";
+    longDescription = ''
+      The GNU Binutils are a collection of binary tools.  The main
+      ones are `ld' (the GNU linker) and `as' (the GNU assembler).
+      They also include the BFD (Binary File Descriptor) library,
+      `gprof', `nm', `strip', etc.
+    '';
+    homepage = "https://www.gnu.org/software/binutils/";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [
+      kristoff3r
+      TethysSvensson
+    ];
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
index 228b89890f96..1199f1dd9f32 100644
--- a/pkgs/development/python-modules/pwntools/default.nix
+++ b/pkgs/development/python-modules/pwntools/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
-  stdenv,
+  callPackage,
+  symlinkJoin,
   buildPythonPackage,
-  debugger,
   fetchPypi,
   capstone,
   colored-traceback,
@@ -26,11 +26,48 @@
   unix-ar,
   zstandard,
   installShellFiles,
+  pwndbg,
+  gdb,
+  runCommandNoCC,
 }:
 
 let
-  debuggerName = lib.strings.getName debugger;
+  binutilsArchs = [
+    "aarch64"
+    "alpha"
+    "arm"
+    "avr"
+    "cris"
+    "hppa"
+    "ia64"
+    "m68k"
+    "mips"
+    "mips64"
+    "msp430"
+    "powerpc"
+    "powerpc64"
+    "s390"
+    "sparc"
+    "vax"
+    "xscale"
+    "i386"
+    "x86_64"
+  ];
+  binutilsPackages = lib.attrsets.genAttrs binutilsArchs (
+    targetArch: callPackage ./binutils.nix { inherit targetArch; }
+  );
+  binutilsAll = symlinkJoin {
+    name = "binutils-cross-all";
+    paths = builtins.attrValues binutilsPackages;
+  };
+  wrap-debugger =
+    pkg: path:
+    runCommandNoCC (lib.strings.getName pkg + "-wrapped") { } ''
+      mkdir -p $out/bin
+      ln -s ${pkg}/bin/${path} $out/bin/pwntools-gdb
+    '';
 in
+
 buildPythonPackage rec {
   pname = "pwntools";
   version = "4.13.1";
@@ -43,8 +80,10 @@ buildPythonPackage rec {
 
   postPatch = ''
     # Upstream hardcoded the check for the command `gdb-multiarch`;
-    # Forcefully use the provided debugger, as `gdb` (hence `pwndbg`) is built with multiarch in `nixpkgs`.
-    sed -i 's/gdb-multiarch/${debuggerName}/' pwnlib/gdb.py
+    # However `gdb` and `pwndbg` is already built with multiarch support.
+    # Here we change name it looks for to `pwntools-gdb` and which matches
+    # the name set by the `wrap-debugger` function.
+    sed -i 's/gdb-multiarch/pwntools-gdb/' pwnlib/gdb.py
   '';
 
   nativeBuildInputs = [ installShellFiles ];
@@ -82,13 +121,17 @@ buildPythonPackage rec {
     installShellCompletion --bash extra/bash_completion.d/shellcraft
   '';
 
-  postFixup = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    mkdir -p "$out/bin"
-    makeWrapper "${debugger}/bin/${debuggerName}" "$out/bin/pwntools-gdb"
-  '';
-
   pythonImportsCheck = [ "pwn" ];
 
+  passthru.binutils = binutilsPackages // {
+    "all" = binutilsAll;
+  };
+  passthru.debugger = {
+    inherit wrap-debugger;
+    gdb = wrap-debugger gdb "gdb";
+    pwndbg = wrap-debugger pwndbg "pwndbg";
+  };
+
   meta = with lib; {
     description = "CTF framework and exploit development library";
     homepage = "https://pwntools.com";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0db51ceecb22..88457db99f16 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10863,9 +10863,7 @@ self: super: with self; {
 
   pwndbg = callPackage ../development/python-modules/pwndbg { };
 
-  pwntools = callPackage ../development/python-modules/pwntools {
-    debugger = pkgs.gdb;
-  };
+  pwntools = callPackage ../development/python-modules/pwntools { };
 
   py-air-control = callPackage ../development/python-modules/py-air-control { };
 
