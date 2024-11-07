From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] cygwin: add pre-libc headers
Date: Thu, 07 Nov 2024 04:29:23 +0000
Message-ID: <354137.patch.12c6e6224f25@nixpkgs.nixlore.dev>
In-Reply-To: <354137@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137/commits/12c6e6224f25799c4f3ae1340498dd41a498285e
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc/common/configure-flags.nix  |  4 ++
 pkgs/os-specific/windows/cygwin/headers.nix   | 40 +++++++++++++++++++
 pkgs/os-specific/windows/default.nix          |  1 +
 .../os-specific/windows/mingw-w64/headers.nix |  2 +
 pkgs/top-level/all-packages.nix               |  1 +
 5 files changed, 48 insertions(+)
 create mode 100644 pkgs/os-specific/windows/cygwin/headers.nix

diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index 25d4f1f53bae..9d33891d661d 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -242,6 +242,10 @@ let
       #   cc1: error: fp software completion requires '-mtrap-precision=i' [-Werror]
       "--disable-werror"
     ]
+    ++ lib.optionals targetPlatform.isCygwin [
+      # doesn't cross-compile under Cygwin
+      "--disable-libvtv"
+    ]
   ;
 
 in configureFlags
diff --git a/pkgs/os-specific/windows/cygwin/headers.nix b/pkgs/os-specific/windows/cygwin/headers.nix
new file mode 100644
index 000000000000..ecceb372b080
--- /dev/null
+++ b/pkgs/os-specific/windows/cygwin/headers.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  fetchpatch,
+  mingw_w64_headers,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "cygwin-headers";
+  version = "3.5.4";
+
+  src = fetchFromGitHub {
+    owner = "mirror";
+    repo = "newlib-cygwin";
+    rev = "cygwin-${finalAttrs.version}";
+    hash = "sha256-ZfT6JhOXLCJOY0vSVz6aKShmtuTN9/0NZ1k1RMSZX4Q=";
+  };
+
+  patches = [
+    (fetchpatch {
+      url = "https://raw.githubusercontent.com/Windows-on-ARM-Experiments/mingw-woarm64-build/371102dfa23b3e56b6759e1a44026d0640d55223/patches/cygwin/0001-before-autogen.patch";
+      sha256 = "sha256-1JsbfYAPpsQSjknZcKfJOHA0RcdmgzkzAI4RcHG1kpA=";
+    })
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/include/
+    ln -s ${mingw_w64_headers}/include/w32api $out/include/
+    cp -r newlib/libc/include/* $out/include/
+    cp -r winsup/cygwin/include/* $out/include/
+  '';
+
+  meta = {
+    platforms = lib.platforms.windows;
+  };
+})
diff --git a/pkgs/os-specific/windows/default.nix b/pkgs/os-specific/windows/default.nix
index 59806318a23e..3e7fd4912060 100644
--- a/pkgs/os-specific/windows/default.nix
+++ b/pkgs/os-specific/windows/default.nix
@@ -16,6 +16,7 @@ lib.makeScope newScope (
     dlfcn = callPackage ./dlfcn { };
 
     w32api = callPackage ./w32api { };
+    cygwin_headers = callPackage ./cygwin/headers.nix { };
 
     mingwrt = callPackage ./mingwrt { };
     mingw_runtime = mingwrt;
diff --git a/pkgs/os-specific/windows/mingw-w64/headers.nix b/pkgs/os-specific/windows/mingw-w64/headers.nix
index daae7ee0aa42..78bee797ac0f 100644
--- a/pkgs/os-specific/windows/mingw-w64/headers.nix
+++ b/pkgs/os-specific/windows/mingw-w64/headers.nix
@@ -17,6 +17,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     cd mingw-w64-headers
   '';
 
+  configureFlags = lib.optionals stdenvNoCC.targetPlatform.isCygwin [ "--enable-w32api" ];
+
   meta = {
     platforms = lib.platforms.windows;
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2963ef53755a..2b51ec2f307e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19546,6 +19546,7 @@ with pkgs;
   preLibcCrossHeaders = let
     inherit (stdenv.targetPlatform) libc;
   in     if stdenv.targetPlatform.isMinGW then targetPackages.windows.mingw_w64_headers or windows.mingw_w64_headers
+    else if stdenv.targetPlatform.isCygwin then targetPackages.windows.cygwin_headers or windows.cygwin_headers
     else if libc == "nblibc" then targetPackages.netbsd.headers or netbsd.headers
     else null;
 
