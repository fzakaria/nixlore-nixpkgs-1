From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agg: drop
Date: Wed, 07 May 2025 15:52:09 +0000
Message-ID: <404961.patch.ff8ac37fb43d@nixpkgs.nixlore.dev>
In-Reply-To: <404961@nixpkgs.nixlore.dev>
References: <404961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404961/commits/ff8ac37fb43d9f049fa4fef39719baf6449824fb
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is gone and the build is still fine because of a cached source
---
 pkgs/development/libraries/agg/default.nix | 82 ----------------------
 pkgs/top-level/aliases.nix                 |  3 +-
 pkgs/top-level/all-packages.nix            |  4 --
 3 files changed, 2 insertions(+), 87 deletions(-)
 delete mode 100644 pkgs/development/libraries/agg/default.nix

diff --git a/pkgs/development/libraries/agg/default.nix b/pkgs/development/libraries/agg/default.nix
deleted file mode 100644
index d004915e04f1..000000000000
--- a/pkgs/development/libraries/agg/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoconf,
-  automake,
-  libtool,
-  pkg-config,
-  freetype,
-  SDL,
-  libX11,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "agg";
-  version = "2.5";
-  src = fetchurl {
-    url = "https://www.antigrain.com/${pname}-${version}.tar.gz";
-    sha256 = "07wii4i824vy9qsvjsgqxppgqmfdxq0xa87i5yk53fijriadq7mb";
-  };
-  nativeBuildInputs = [
-    pkg-config
-    autoconf
-    automake
-    libtool
-  ];
-  buildInputs =
-    [
-      freetype
-      SDL
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      libX11
-    ];
-
-  postPatch = ''
-    substituteInPlace include/agg_renderer_outline_aa.h \
-      --replace 'line_profile_aa& profile() {' 'const line_profile_aa& profile() {'
-  '';
-
-  # fix build with new automake, from Gentoo ebuild
-  preConfigure = ''
-    sed -i '/^AM_C_PROTOTYPES/d' configure.in
-    sh autogen.sh
-  '';
-
-  configureFlags =
-    [
-      (lib.enableFeature stdenv.hostPlatform.isLinux "platform")
-      (lib.enableFeature (!stdenv.hostPlatform.isDarwin) "sdltest")
-      "--enable-examples=no"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      "--x-includes=${lib.getDev libX11}/include"
-      "--x-libraries=${lib.getLib libX11}/lib"
-    ];
-
-  NIX_CFLAGS_COMPILE = [ "-fpermissive" ];
-
-  # libtool --tag=CXX --mode=link g++ -g -O2 libexamples.la ../src/platform/X11/libaggplatformX11.la ../src/libagg.la -o alpha_mask2 alpha_mask2.o
-  # libtool: error: cannot find the library 'libexamples.la'
-  enableParallelBuilding = false;
-
-  meta = {
-    description = "High quality rendering engine for C++";
-
-    longDescription = ''
-      Anti-Grain Geometry (AGG) is an Open Source, free of charge
-      graphic library, written in industrially standard C++.  The
-      terms and conditions of use AGG are described on The License
-      page.  AGG doesn't depend on any graphic API or technology.
-      Basically, you can think of AGG as of a rendering engine that
-      produces pixel images in memory from some vectorial data.  But
-      of course, AGG can do much more than that.
-    '';
-
-    license = lib.licenses.gpl2Plus;
-    homepage = "http://www.antigrain.com/";
-    platforms = lib.platforms.unix;
-    hydraPlatforms = lib.platforms.linux; # build hangs on both Darwin platforms, needs investigation
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ca3b4c3a7efe..f3a81fd6f760 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -261,7 +261,8 @@ mapAliases {
   addOpenGLRunpath = throw "addOpenGLRunpath has been removed. Use addDriverRunpath instead."; # Converted to throw 2024-11-17
   aeon = throw "aeon has been removed from nixpkgs, as it was broken and unmaintained"; # Added 2024-07-15
   afl = throw "afl has been removed as the upstream project was archived. Consider using 'aflplusplus'"; # Added 2024-04-21
-  agda-pkg = throw "agda-pkg has been removed due to being unmaintained"; # Added 2024-09-10"
+  agda-pkg = throw "agda-pkg has been removed due to being unmaintained"; # Added 2024-09-10
+  agg = "'agg' has been removed due to upstream being unavailable"; # Added 2025-05-07
   ajour = throw "ajour has been removed, the project was archived upstream on 2024-09-17."; # Added 2025-03-12
   akkoma-emoji = recurseIntoAttrs {
     blobs_gg = lib.warnOnInstantiate "'akkoma-emoji.blobs_gg' has been renamed to 'blobs_gg'" blobs_gg; # Added 2025-03-14
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bd8561acc5ee..c2ccf74a1e37 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7830,10 +7830,6 @@ with pkgs;
 
   acl = callPackage ../development/libraries/acl { };
 
-  agg = callPackage ../development/libraries/agg {
-    stdenv = gccStdenv;
-  };
-
   allegro = allegro4;
   allegro4 = callPackage ../development/libraries/allegro { };
   allegro5 = callPackage ../development/libraries/allegro/5.nix { };
