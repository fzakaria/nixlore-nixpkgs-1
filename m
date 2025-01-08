From: "Shogo Takata" <shogo.takata@riken.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] povray: fix build
Date: Wed, 08 Jan 2025 01:23:58 +0000
Message-ID: <371983.patch.b61609007458@nixpkgs.nixlore.dev>
In-Reply-To: <371983@nixpkgs.nixlore.dev>
References: <371983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371983/commits/b61609007458b10b5eb9765f11f1f4471a6e0bf4
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/povray/package.nix     | 91 ++++++++++++++++++++++++++
 pkgs/tools/graphics/povray/default.nix | 85 ------------------------
 pkgs/top-level/all-packages.nix        |  6 --
 3 files changed, 91 insertions(+), 91 deletions(-)
 create mode 100644 pkgs/by-name/po/povray/package.nix
 delete mode 100644 pkgs/tools/graphics/povray/default.nix

diff --git a/pkgs/by-name/po/povray/package.nix b/pkgs/by-name/po/povray/package.nix
new file mode 100644
index 000000000000..9dd19ef88e2a
--- /dev/null
+++ b/pkgs/by-name/po/povray/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoconf,
+  automake,
+  boost,
+  zlib,
+  libX11,
+  libICE,
+  libSM,
+  libpng,
+  libjpeg,
+  libtiff,
+  pkg-config,
+  SDL2,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "povray";
+  version = "3.8.0-beta.2";
+
+  src = fetchFromGitHub {
+    owner = "POV-Ray";
+    repo = "povray";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-BsWalXzEnymiRbBfE/gsNyWgAqzbxEzO/EQiJpbwoKs=";
+  };
+
+  nativeBuildInputs = [
+    automake
+    autoconf
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost
+    libX11
+    libICE
+    libSM
+    libpng
+    libjpeg
+    libtiff
+    SDL2
+    zlib
+  ];
+
+  # the installPhase wants to put files into $HOME. I let it put the files
+  # to $TMPDIR, so they don't get into the $out
+  postPatch = ''
+    cd unix
+    ./prebuild.sh
+    cd ..
+    sed -i -e 's/^povconfuser.*/povconfuser=$(TMPDIR)\/povray/' Makefile.{am,in}
+    sed -i -e 's/^povuser.*/povuser=$(TMPDIR)\/.povray/' Makefile.{am,in}
+    sed -i -e 's/^povowner.*/povowner=nobody/' Makefile.{am,in}
+    sed -i -e 's/^povgroup.*/povgroup=nogroup/' Makefile.{am,in}
+  '';
+
+  # https://github.com/POV-Ray/povray/issues/460
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-fno-finite-math-only"
+    "-DBOOST_BIND_GLOBAL_PLACEHOLDERS"
+  ];
+
+  configureFlags = [
+    "COMPILED_BY=NixOS"
+    "--with-boost-thread=boost_thread"
+    "--with-x"
+  ];
+
+  enableParallelBuilding = true;
+
+  preInstall = ''
+    mkdir "$TMP/bin"
+    for i in chown chgrp; do
+      echo '#!${stdenv.shell}' >> "$TMP/bin/$i"
+      chmod +x "$TMP/bin/$i"
+      PATH="$TMP/bin:$PATH"
+    done
+  '';
+
+  meta = {
+    homepage = "http://www.povray.org/";
+    description = "Persistence of Vision Raytracer";
+    license = lib.licenses.free;
+    platforms = lib.platforms.linux;
+    mainProgram = "povray";
+    maintainers = with lib.maintainers; [ fgaz ];
+  };
+})
diff --git a/pkgs/tools/graphics/povray/default.nix b/pkgs/tools/graphics/povray/default.nix
deleted file mode 100644
index 1309f506c556..000000000000
--- a/pkgs/tools/graphics/povray/default.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoconf,
-  automake,
-  boost,
-  zlib,
-  libX11,
-  libICE,
-  libSM,
-  libpng,
-  libjpeg,
-  libtiff,
-  pkg-config,
-  SDL2,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "povray";
-  version = "3.8.0-beta.2";
-
-  src = fetchFromGitHub {
-    owner = "POV-Ray";
-    repo = "povray";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-BsWalXzEnymiRbBfE/gsNyWgAqzbxEzO/EQiJpbwoKs=";
-  };
-
-  nativeBuildInputs = [
-    automake
-    autoconf
-    pkg-config
-  ];
-
-  buildInputs = [
-    boost
-    libX11
-    libICE
-    libSM
-    libpng
-    libjpeg
-    libtiff
-    SDL2
-    zlib
-  ];
-
-  # the installPhase wants to put files into $HOME. I let it put the files
-  # to $TMPDIR, so they don't get into the $out
-  postPatch = ''
-    cd unix
-    ./prebuild.sh
-    cd ..
-    sed -i -e 's/^povconfuser.*/povconfuser=$(TMPDIR)\/povray/' Makefile.{am,in}
-    sed -i -e 's/^povuser.*/povuser=$(TMPDIR)\/.povray/' Makefile.{am,in}
-    sed -i -e 's/^povowner.*/povowner=nobody/' Makefile.{am,in}
-    sed -i -e 's/^povgroup.*/povgroup=nogroup/' Makefile.{am,in}
-  '';
-
-  configureFlags = [
-    "COMPILED_BY=NixOS"
-    "--with-boost-thread=boost_thread"
-    "--with-x"
-  ];
-
-  enableParallelBuilding = true;
-
-  preInstall = ''
-    mkdir "$TMP/bin"
-    for i in chown chgrp; do
-      echo '#!${stdenv.shell}' >> "$TMP/bin/$i"
-      chmod +x "$TMP/bin/$i"
-      PATH="$TMP/bin:$PATH"
-    done
-  '';
-
-  meta = {
-    homepage = "http://www.povray.org/";
-    description = "Persistence of Vision Raytracer";
-    license = lib.licenses.free;
-    platforms = lib.platforms.linux;
-    mainProgram = "povray";
-    maintainers = with lib.maintainers; [ fgaz ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b2adaaccdbd2..78a080bb0215 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4818,12 +4818,6 @@ with pkgs;
 
   polaris-web = callPackage ../servers/polaris/web.nix { };
 
-  povray = callPackage ../tools/graphics/povray {
-    # https://github.com/POV-Ray/povray/issues/460
-    # https://github.com/NixOS/nixpkgs/issues/311017
-    stdenv = gcc12Stdenv;
-  };
-
   projectlibre = callPackage ../applications/misc/projectlibre {
     jre = jre8;
     jdk = jdk8;
