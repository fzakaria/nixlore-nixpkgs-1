From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] guile_1_8_8: refactor
Date: Fri, 04 Oct 2024 22:47:14 +0000
Message-ID: <346539.patch.b86f3bbeb861@nixpkgs.nixlore.dev>
In-Reply-To: <346539@nixpkgs.nixlore.dev>
References: <346539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346539/commits/b86f3bbeb861ed0bf57d8131bea1840c72ee576c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- nixfmt-rfc-style
- reorder input set
- finalAttrs
- hammer
- guile team
---
 pkgs/by-name/gu/guile_1_8_8/package.nix | 109 +++++++++++++-----------
 1 file changed, 59 insertions(+), 50 deletions(-)

diff --git a/pkgs/by-name/gu/guile_1_8_8/package.nix b/pkgs/by-name/gu/guile_1_8_8/package.nix
index aca1923614ea..11e57c93fa07 100644
--- a/pkgs/by-name/gu/guile_1_8_8/package.nix
+++ b/pkgs/by-name/gu/guile_1_8_8/package.nix
@@ -1,53 +1,55 @@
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
+{
+  lib,
+  buildPackages,
+  fetchurl,
+  gawk,
+  gmp,
+  libtool,
+  makeWrapper,
+  pkg-config,
+  pkgsBuildBuild,
+  readline,
+  stdenv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "guile";
   version = "1.8.8";
 
   src = fetchurl {
-    url = "mirror://gnu/${pname}/${pname}-${version}.tar.gz";
+    url = "mirror://gnu/guile/guile-${finalAttrs.version}.tar.gz";
     sha256 = "0l200a0v7h8bh0cwz6v7hc13ds39cgqsmfrks55b1rbj5vniyiy3";
   };
 
-  outputs = [ "out" "dev" "info" ];
-  setOutputFlags = false; # $dev gets into the library otherwise
+  patches = [
+    # Fix doc snarfing with GCC 4.5.
+    ./patches/0000-cpp-4.5.patch
+    # Self explanatory
+    ./patches/0001-CVE-2016-8605.patch
+  ];
 
-  # GCC 4.6 raises a number of set-but-unused warnings.
-  configureFlags = [
-    "--disable-error-on-warning"
-  ]
-  # Guile needs patching to preset results for the configure tests about
-  # pthreads, which work only in native builds.
-  ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform)
-    "--with-threads=no";
+  outputs = [
+    "out"
+    "dev"
+    "info"
+  ];
 
   depsBuildBuild = [
     buildPackages.stdenv.cc
-  ]
-  ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform)
-    pkgsBuildBuild.guile_1_8;
+  ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [ pkgsBuildBuild.guile_1_8 ];
+
   nativeBuildInputs = [
     makeWrapper
     pkg-config
   ];
+
   buildInputs = [
     libtool
     readline
   ];
+
   propagatedBuildInputs = [
     gmp
-
     # XXX: These ones aren't normally needed here, but `libguile*.la' has '-l'
     # flags for them without corresponding '-L' flags. Adding them here will add
     # the needed `-L' flags.  As for why the `.la' file lacks the `-L' flags,
@@ -55,44 +57,51 @@ stdenv.mkDerivation rec {
     libtool
   ];
 
-  patches = [
-    # Fix doc snarfing with GCC 4.5.
-    ./patches/0000-cpp-4.5.patch
-    # Self explanatory
-    ./patches/0001-CVE-2016-8605.patch
-  ];
+  configureFlags =
+    [
+      # GCC 4.6 raises a number of set-but-unused warnings.
+      (lib.enableFeature false "error-on-warning")
+    ]
+    ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+      # Guile needs patching to preset results for the configure tests about
+      # pthreads, which work only in native builds.
+      (lib.withFeature false "threads")
+    ];
 
   preBuild = ''
     sed -e '/lt_dlinit/a  lt_dladdsearchdir("'$out/lib'");' -i libguile/dynl.c
   '';
 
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
+  postInstall =
+    ''
+      wrapProgram $out/bin/guile-snarf --prefix PATH : "${lib.getBin gawk}/bin"
+    ''
+    # XXX: See http://thread.gmane.org/gmane.comp.lib.gnulib.bugs/18903 for why
+    # `--with-libunistring-prefix' and similar options coming from
+    # `AC_LIB_LINKFLAGS_BODY' don't work on NixOS/x86_64.
+    + ''
+      sed -i "$out/lib/pkgconfig/guile"-*.pc -e "s|-lltdl|-L${lib.getLib libtool}/lib -lltdl|g"
+    '';
 
   # One test fails.
   # ERROR: file: "libtest-asmobs", message: "file not found"
   # This is fixed here:
   # <https://git.savannah.gnu.org/cgit/guile.git/commit/?h=branch_release-1-8&id=a0aa1e5b69d6ef0311aeea8e4b9a94eae18a1aaf>.
   doCheck = false;
-  doInstallCheck = doCheck;
+
+  doInstallCheck = false;
+
+  setOutputFlags = false; # $dev gets into $lib otherwise
 
   setupHook = ./setup-hook.sh;
 
   passthru = {
-    effectiveVersion = lib.versions.majorMinor version;
+    effectiveVersion = lib.versions.majorMinor finalAttrs.version;
     siteCcacheDir = "lib/guile/site-ccache";
     siteDir = "share/guile/site";
   };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://www.gnu.org/software/guile/";
     description = "Embeddable Scheme implementation";
     longDescription = ''
@@ -103,8 +112,8 @@ stdenv.mkDerivation rec {
       system calls, networking support, multiple threads, dynamic linking, a
       foreign function call interface, and powerful string processing.
     '';
-    license = licenses.lgpl3Plus;
-    maintainers = with maintainers; [ ludo ];
-    platforms = platforms.all;
+    license = lib.licenses.lgpl3Plus;
+    maintainers = lib.teams.guile.members ++ (with lib.maintainers; [ ludo ]);
+    platforms = lib.platforms.all;
   };
-}
+})
