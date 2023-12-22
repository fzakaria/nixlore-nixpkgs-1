From: =?utf-8?q?=D0=A1=D1=83=D1=85=D0=B0=D1=80=D0=B8=D0=BA?= <65870+suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pharo: 10.0.8 -> 10.0.9
Date: Fri, 22 Dec 2023 01:09:27 +0000
Message-ID: <275934.patch.8fec2c0ae763@nixpkgs.nixlore.dev>
In-Reply-To: <275934@nixpkgs.nixlore.dev>
References: <275934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275934/commits/8fec2c0ae7634910bf9b36ce6d7141e073c21f13
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/pharo/default.nix | 159 ++++++++++++++---------------
 1 file changed, 79 insertions(+), 80 deletions(-)

diff --git a/pkgs/development/pharo/default.nix b/pkgs/development/pharo/default.nix
index 3c17b2bd7933..496cac16c4f6 100644
--- a/pkgs/development/pharo/default.nix
+++ b/pkgs/development/pharo/default.nix
@@ -1,101 +1,100 @@
-{ cairo
-, cmake
+{ stdenv
+, lib
 , fetchurl
+, makeBinaryWrapper
+, cmake
+, cairo
 , freetype
-, gcc
-, git
-, gnumake
-, lib
 , libffi
 , libgit2
 , libpng
 , libuuid
-, makeBinaryWrapper
 , openssl
 , pixman
-, runtimeShell
 , SDL2
-, stdenv
-, unzip
 }:
+
 let
   inherit (lib.strings) makeLibraryPath;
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
+  pharoVm = "PharoVM-10.0.9-de76067";
 in
-stdenv.mkDerivation {
-  pname = "pharo";
-  version = "10.0.8";
-  src = pharo-sources;
+  stdenv.mkDerivation (finalAttrs: {
+    pname = "pharo";
+    version = "10.0.9";
+    src = fetchurl {
+      # It is necessary to download from there instead of from the repository because that archive
+      # also contains artifacts necessary for the bootstrapping.
+      url = "https://files.pharo.org/vm/pharo-spur64-headless/Linux-x86_64/source/${pharoVm}-Linux-x86_64-c-src.tar.gz";
+      hash = "sha256-55ezsAvjj70Vj/unMtF1MH/pkoQhUp4fW5ap5VPwGL8=";
+    };
 
-  buildInputs = [
-    cairo
-    libgit2
-    libpng
-    pixman
-    SDL2
-  ];
+    buildInputs = [
+      cairo
+      freetype
+      libffi
+      libgit2
+      libpng
+      libuuid
+      openssl
+      pixman
+      SDL2
+    ];
 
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
+    nativeBuildInputs = [ cmake makeBinaryWrapper ];
 
-  cmakeFlags = [
-    # Necessary to perform the bootstrapping without already having Pharo available.
-    "-DGENERATED_SOURCE_DIR=."
-    "-DALWAYS_INTERACTIVE=ON"
-    "-DBUILD_IS_RELEASE=ON"
-    "-DGENERATE_SOURCES=OFF"
-    # Prevents CMake from trying to download stuff.
-    "-DBUILD_BUNDLE=OFF"
-  ];
+    dontPatchELF = true;
 
-  installPhase = ''
-    runHook preInstall
+    cmakeFlags = [
+      # Necessary to perform the bootstrapping without already having Pharo available.
+      "-DGENERATED_SOURCE_DIR=."
+      "-DALWAYS_INTERACTIVE=ON"
+      "-DBUILD_IS_RELEASE=ON"
+      "-DGENERATE_SOURCES=OFF"
+      # Prevents CMake from trying to download stuff.
+      "-DBUILD_BUNDLE=OFF"
+    ];
 
-    cmake --build . --target=install
-    mkdir -p "$out/lib"
-    mkdir "$out/bin"
-    cp build/vm/*.so* "$out/lib/"
-    cp build/vm/pharo "$out/bin/pharo"
-    patchelf --allowed-rpath-prefixes "$NIX_STORE" --shrink-rpath "$out/bin/pharo"
-    wrapProgram "$out/bin/pharo" --set LD_LIBRARY_PATH "${library_path}"
+    installPhase = ''
+      runHook preInstall
 
-    runHook postInstall
-  '';
+      cmake --build . --target=install
+      mkdir -p "$out/lib" "$out/bin"
+      cp build/vm/*.so* "$out/lib/"
+      cp build/vm/pharo "$out/bin/pharo"
 
-  meta = with lib; {
-    description = "Clean and innovative Smalltalk-inspired environment";
-    homepage = "https://pharo.org";
-    license = licenses.mit;
-    longDescription = ''
-      Pharo's goal is to deliver a clean, innovative, free open-source
-      Smalltalk-inspired environment. By providing a stable and small core
-      system, excellent dev tools, and maintained releases, Pharo is an
-      attractive platform to build and deploy mission critical applications.
+      runHook postInstall
     '';
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
+
+    preFixup = let
+      libPath = lib.makeLibraryPath (finalAttrs.buildInputs ++ [
+        stdenv.cc.cc.lib
+        "$out"
+      ]);
+    in ''
+      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+        --set-rpath "${libPath}" \
+        $out/bin/pharo
+      patchelf --shrink-rpath $out/bin/pharo
+      patchelf --set-rpath "${libPath}" $out/lib/*.so
+      patchelf --shrink-rpath $out/lib/*.so
+
+      patchelf --set-rpath "${libPath}" $out/lib/libPharoVMCore.so
+      ln -s "${libgit2}/lib/libgit2.so" $out/lib/libgit2.so.1.1
+      wrapProgram "$out/bin/pharo" --argv0 $out/bin/pharo --prefix LD_LIBRARY_PATH ":" "${libPath}"
+    '';
+
+    meta = {
+      description = "Clean and innovative Smalltalk-inspired environment";
+      homepage = "https://pharo.org";
+      license = lib.licenses.mit;
+      longDescription = ''
+        Pharo's goal is to deliver a clean, innovative, free open-source
+        Smalltalk-inspired environment. By providing a stable and small core
+        system, excellent dev tools, and maintained releases, Pharo is an
+        attractive platform to build and deploy mission critical applications.
+      '';
+      mainProgram = "pharo";
+      maintainers = with lib.maintainers; [ suhr ];
+      platforms = [ "x86_84-linux" ];
+    };
+  })
