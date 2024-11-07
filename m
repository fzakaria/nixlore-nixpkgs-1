From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] cygwin: create libc from joined newlib-cygwin and mingw_w64
Date: Thu, 07 Nov 2024 04:29:27 +0000
Message-ID: <354137.patch.85dd4c2a0385@nixpkgs.nixlore.dev>
In-Reply-To: <354137@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137/commits/85dd4c2a0385b73ddee90b382f6d998a41d25adf
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/windows/cygwin/default.nix | 107 ++++++++++++--------
 1 file changed, 64 insertions(+), 43 deletions(-)

diff --git a/pkgs/os-specific/windows/cygwin/default.nix b/pkgs/os-specific/windows/cygwin/default.nix
index a5b95f2b5b90..6f2ed2cf3729 100644
--- a/pkgs/os-specific/windows/cygwin/default.nix
+++ b/pkgs/os-specific/windows/cygwin/default.nix
@@ -10,56 +10,77 @@
   flex,
   perl,
   mingw_w64,
+  symlinkJoin,
 }:
 
-stdenv.mkDerivation {
-  pname = "cygwin";
+let
+  newlib-cygwin = stdenv.mkDerivation {
+    pname = "cygwin";
 
-  inherit (cygwin_headers)
-    version
-    src
-    meta
-    patches
-    ;
+    inherit (cygwin_headers)
+      version
+      src
+      meta
+      patches
+      ;
 
-  preConfigure = ''
-    pushd winsup
-    aclocal --force
-    autoconf -f
-    automake -ac
-    rm -rf autom4te.cache
-    popd
-    patch -p0 -i ${./after-autogen.patch}
-  '';
+    preConfigure = ''
+      pushd winsup
+      aclocal --force
+      autoconf -f
+      automake -ac
+      rm -rf autom4te.cache
+      popd
+      patch -p0 -i ${./after-autogen.patch}
+    '';
 
-  postPatch = ''
-    patchShebangs --build winsup/cygwin/scripts
-  '';
+    postPatch = ''
+      patchShebangs --build winsup/cygwin/scripts
+    '';
 
-  env.CXXFLAGS_FOR_TARGET = "-Wno-error";
+    env.CXXFLAGS_FOR_TARGET = "-Wno-error";
 
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = [
-    autoconf
-    automake
-    bison
-    cocom-tool-set
-    flex
-    perl
-  ];
-  buildInputs = [ mingw_w64 ];
+    depsBuildBuild = [ buildPackages.stdenv.cc ];
+    nativeBuildInputs = [
+      autoconf
+      automake
+      bison
+      cocom-tool-set
+      flex
+      perl
+    ];
+    buildInputs = [ mingw_w64 ];
 
-  hardeningDisable = [ "fortify" ];
-  configurePlatforms = [
-    "build"
-    "target"
-  ];
-  configureFlags = [
-    "--disable-shared"
-    "--disable-doc"
-    "--enable-static"
-    "--disable-dumper"
-    "--with-cross-bootstrap"
-    "ac_cv_prog_CC=gcc"
+    postInstall = ''
+      mv $out/x86_64-pc-cygwin/* $out/
+      rmdir $out/x86_64-pc-cygwin
+    '';
+
+    hardeningDisable = [
+      "fortify"
+      "stackprotector"
+    ];
+    configurePlatforms = [
+      "build"
+      "target"
+    ];
+    configureFlags = [
+      "--disable-shared"
+      "--disable-doc"
+      "--enable-static"
+      "--disable-dumper"
+      "--with-cross-bootstrap"
+      "ac_cv_prog_CC=gcc"
+    ];
+  };
+in
+# TODO: Is there something like nix-support which would achieve this better?
+symlinkJoin {
+  pname = "cygwin-and-mingw_w64";
+  inherit (newlib-cygwin) version;
+  paths = [
+    newlib-cygwin
+    mingw_w64
+    mingw_w64.dev
   ];
 }
