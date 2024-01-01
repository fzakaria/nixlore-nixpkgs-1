From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pharo: cleanup, add more library paths to wrapper
Date: Mon, 01 Jan 2024 10:10:24 +0000
Message-ID: <278043.patch.b756f2aaefc6@nixpkgs.nixlore.dev>
In-Reply-To: <278043@nixpkgs.nixlore.dev>
References: <278043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278043/commits/b756f2aaefc6920647f159cba79519f1132bdf67
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/pharo/package.nix  |  97 +++++++++++++++++++++++++++
 pkgs/development/pharo/default.nix | 101 -----------------------------
 pkgs/top-level/all-packages.nix    |   2 -
 3 files changed, 97 insertions(+), 103 deletions(-)
 create mode 100644 pkgs/by-name/ph/pharo/package.nix
 delete mode 100644 pkgs/development/pharo/default.nix

diff --git a/pkgs/by-name/ph/pharo/package.nix b/pkgs/by-name/ph/pharo/package.nix
new file mode 100644
index 000000000000..dd505def7162
--- /dev/null
+++ b/pkgs/by-name/ph/pharo/package.nix
@@ -0,0 +1,97 @@
+{ lib
+, stdenv
+, cairo
+, cmake
+, fetchurl
+, freetype
+, libffi
+, libgit2
+, libpng
+, libuuid
+, makeBinaryWrapper
+, openssl
+, pixman
+, SDL2
+, unzip
+}:
+
+stdenv.mkDerivation {
+  pname = "pharo";
+  version = "10.0.8";
+
+  src = fetchurl {
+    # It is necessary to download from there instead of from the repository because that archive
+    # also contains artifacts necessary for the bootstrapping.
+    url = "https://files.pharo.org/vm/pharo-spur64-headless/Linux-x86_64/source/PharoVM-10.0.8-b323c5f-Linux-x86_64-c-src.zip";
+    hash = "sha256-5IHymk6yl3pMLG3FeM4nqos0yLYMa3B2+hYW08Yo1V0=";
+  };
+
+  strictDeps = true;
+
+  buildInputs = [
+    cairo
+    freetype
+    libffi
+    libgit2
+    libpng
+    libuuid
+    openssl
+    pixman
+    SDL2
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    makeBinaryWrapper
+    unzip
+  ];
+
+  cmakeFlags = [
+    # Necessary to perform the bootstrapping without already having Pharo available.
+    "-DGENERATED_SOURCE_DIR=."
+    "-DALWAYS_INTERACTIVE=ON"
+    "-DBUILD_IS_RELEASE=ON"
+    "-DGENERATE_SOURCES=OFF"
+    # Prevents CMake from trying to download stuff.
+    "-DBUILD_BUNDLE=OFF"
+  ];
+
+  installPhase =
+    let
+      library_path = lib.strings.makeLibraryPath [
+        "$out"
+        cairo
+        freetype
+        libgit2
+        SDL2
+      ];
+    in
+    ''
+      runHook preInstall
+
+      cmake --build . --target=install
+      mkdir -p "$out/lib"
+      mkdir "$out/bin"
+      cp build/vm/*.so* "$out/lib/"
+      cp build/vm/pharo "$out/bin/pharo"
+      patchelf --allowed-rpath-prefixes "$NIX_STORE" --shrink-rpath "$out/bin/pharo"
+      wrapProgram "$out/bin/pharo" --set LD_LIBRARY_PATH "${library_path}"
+
+      runHook postInstall
+    '';
+
+  meta = {
+    description = "Clean and innovative Smalltalk-inspired environment";
+    homepage = "https://pharo.org";
+    license = lib.licenses.mit;
+    longDescription = ''
+      Pharo's goal is to deliver a clean, innovative, free open-source
+      Smalltalk-inspired environment. By providing a stable and small core
+      system, excellent dev tools, and maintained releases, Pharo is an
+      attractive platform to build and deploy mission critical applications.
+    '';
+    maintainers = with lib.maintainers; [ ehmry ];
+    mainProgram = "pharo";
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/pharo/default.nix b/pkgs/development/pharo/default.nix
deleted file mode 100644
index 3c17b2bd7933..000000000000
--- a/pkgs/development/pharo/default.nix
+++ /dev/null
@@ -1,101 +0,0 @@
-{ cairo
-, cmake
-, fetchurl
-, freetype
-, gcc
-, git
-, gnumake
-, lib
-, libffi
-, libgit2
-, libpng
-, libuuid
-, makeBinaryWrapper
-, openssl
-, pixman
-, runtimeShell
-, SDL2
-, stdenv
-, unzip
-}:
-let
-  inherit (lib.strings) makeLibraryPath;
-  pharo-sources = fetchurl {
-    # It is necessary to download from there instead of from the repository because that archive
-    # also contains artifacts necessary for the bootstrapping.
-    url = "https://files.pharo.org/vm/pharo-spur64-headless/Linux-x86_64/source/PharoVM-10.0.8-b323c5f-Linux-x86_64-c-src.zip";
-    hash = "sha256-5IHymk6yl3pMLG3FeM4nqos0yLYMa3B2+hYW08Yo1V0=";
-  };
-  library_path = makeLibraryPath [
-    libgit2
-    SDL2
-    cairo
-    "$out"
-  ];
-in
-stdenv.mkDerivation {
-  pname = "pharo";
-  version = "10.0.8";
-  src = pharo-sources;
-
-  buildInputs = [
-    cairo
-    libgit2
-    libpng
-    pixman
-    SDL2
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    freetype
-    gcc
-    git
-    gnumake
-    libffi
-    libuuid
-    makeBinaryWrapper
-    openssl
-    pixman
-    SDL2
-    unzip
-  ];
-
-  cmakeFlags = [
-    # Necessary to perform the bootstrapping without already having Pharo available.
-    "-DGENERATED_SOURCE_DIR=."
-    "-DALWAYS_INTERACTIVE=ON"
-    "-DBUILD_IS_RELEASE=ON"
-    "-DGENERATE_SOURCES=OFF"
-    # Prevents CMake from trying to download stuff.
-    "-DBUILD_BUNDLE=OFF"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    cmake --build . --target=install
-    mkdir -p "$out/lib"
-    mkdir "$out/bin"
-    cp build/vm/*.so* "$out/lib/"
-    cp build/vm/pharo "$out/bin/pharo"
-    patchelf --allowed-rpath-prefixes "$NIX_STORE" --shrink-rpath "$out/bin/pharo"
-    wrapProgram "$out/bin/pharo" --set LD_LIBRARY_PATH "${library_path}"
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Clean and innovative Smalltalk-inspired environment";
-    homepage = "https://pharo.org";
-    license = licenses.mit;
-    longDescription = ''
-      Pharo's goal is to deliver a clean, innovative, free open-source
-      Smalltalk-inspired environment. By providing a stable and small core
-      system, excellent dev tools, and maintained releases, Pharo is an
-      attractive platform to build and deploy mission critical applications.
-    '';
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a509bf8a4995..5f27b187c503 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18221,8 +18221,6 @@ with pkgs;
 
   rappel = callPackage ../development/misc/rappel { };
 
-  pharo = callPackage ../development/pharo { };
-
   protege-distribution = callPackage ../development/web/protege-distribution { };
 
   publii = callPackage ../development/web/publii {};
