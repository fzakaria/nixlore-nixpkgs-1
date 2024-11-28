From: "ArchercatNEO" <tururu.pompella@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slang: init at 2024.14.6
Date: Thu, 28 Nov 2024 20:03:38 +0000
Message-ID: <359938.patch.abe791a6dc59@nixpkgs.nixlore.dev>
In-Reply-To: <359938@nixpkgs.nixlore.dev>
References: <359938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359938/commits/abe791a6dc59857fd7f8320c691088b5d6605eb7
X-GitHub-Login: ArchercatNEO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slang/package.nix | 138 ++++++++++++------------------
 1 file changed, 56 insertions(+), 82 deletions(-)

diff --git a/pkgs/by-name/sl/slang/package.nix b/pkgs/by-name/sl/slang/package.nix
index 7d67d22eb3e0..2ea600b126a3 100644
--- a/pkgs/by-name/sl/slang/package.nix
+++ b/pkgs/by-name/sl/slang/package.nix
@@ -1,102 +1,76 @@
-{ lib, stdenv, fetchurl
-, libiconv
-, libpng
-, ncurses
-, pcre
-, readline
-, zlib
-, writeScript
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  cmake,
+  ninja,
+  python3,
+  vulkan-headers,
+  xorg
 }:
-
 stdenv.mkDerivation rec {
   pname = "slang";
-  version = "2.3.3";
-
-  src = fetchurl {
-    url = "https://www.jedsoft.org/releases/slang/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-+RRQVK4TGXPGEgjqgkhtXdEOPFza0jt8SgYXdDyPWhg=";
-  };
+  version = "2024.14.6";
+  rev = "e6cf93e3e638cb981a9be392a2f48ea06acd4e3f";
 
-  outputs = [ "out" "dev" "man" "doc" ];
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
 
-  # Fix some wrong hardcoded paths
-  preConfigure = ''
-    sed -ie "s|/usr/lib/terminfo|${ncurses.out}/lib/terminfo|" configure
-    sed -ie "s|/usr/lib/terminfo|${ncurses.out}/lib/terminfo|" src/sltermin.c
-    sed -ie "s|/bin/ln|ln|" src/Makefile.in
-    sed -ie "s|-ltermcap|-lncurses|" ./configure
-  '';
+  src = fetchFromGitHub {
+    owner = "shader-slang";
+    repo = "slang";
+    inherit rev;
+    fetchSubmodules = true;
+    hash = "sha256-q/FR7CA3FddbHBmINOqQqfmOhlusswv3femKFax2AnM=";
+  };
 
-  configureFlags = [
-    "--with-pcre=${pcre.dev}"
-    "--with-png=${libpng.dev}"
-    "--with-readline=${readline.dev}"
-    "--with-z=${zlib.dev}"
+  nativeBuildInputs = [
+    cmake
+    ninja
+    python3
   ];
 
   buildInputs = [
-    libpng
-    pcre
-    readline
-    zlib
-  ] ++ lib.optionals (stdenv.hostPlatform.isDarwin) [ libiconv ];
-
-  propagatedBuildInputs = [ ncurses ];
+    vulkan-headers
+    xorg.libX11
+  ];
 
-  buildFlags = lib.optional stdenv.hostPlatform.isStatic "static";
-  installTargets = lib.optional stdenv.hostPlatform.isStatic "install-static";
+  cmakeFlags = [
+    "-DSLANG_VERSION_FULL=${rev}"
+  ];
 
-  preBuild = ''
-    makeFlagsArray+=(AR_CR="${stdenv.cc.targetPrefix}ar cr")
+  configurePhase = ''
+    cmake --preset default
   '';
 
-  enableParallelBuilding = true;
-
-  postInstall = ''
-    find "$out"/lib/ -name '*.so' -exec chmod +x "{}" \;
-    sed '/^Libs:/s/$/ -lncurses/' -i "$dev"/lib/pkgconfig/slang.pc
+  buildPhase = ''
+    cmake --build --preset release
   '';
 
-  passthru = {
-    updateScript = writeScript "update-slang" ''
-      #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p curl pcre common-updater-scripts
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $dev/dev
+    mkdir -p $doc/doc
 
-      set -eu -o pipefail
+    cmake --install ./build --prefix $out
 
-      # Expect the text in format of 'Version 2.3.3</td>'
-      new_version="$(curl -s https://www.jedsoft.org/slang/ |
-          pcregrep -o1 'Version ([0-9.]+)</td>')"
-      update-source-version ${pname} "$new_version"
-    '';
-  };
-
-  meta = with lib; {
-    description = "Small, embeddable multi-platform programming library";
-    longDescription = ''
-      S-Lang is an interpreted language that was designed from the start to be
-      easily embedded into a program to provide it with a powerful extension
-      language. Examples of programs that use S-Lang as an extension language
-      include the jed text editor and the slrn newsreader. Although S-Lang does
-      not exist as a separate application, it is distributed with a quite
-      capable program called slsh ("slang-shell") that embeds the interpreter
-      and allows one to execute S-Lang scripts, or simply experiment with S-Lang
-      at an interactive prompt. Many of the the examples in this document are
-      presented in the context of one of the above applications.
+    mv $out/include $dev/include
+    mv $out/share $doc/share
+  '';
 
-      S-Lang is also a programmer's library that permits a programmer to develop
-      sophisticated platform-independent software. In addition to providing the
-      S-Lang interpreter, the library provides facilities for screen management,
-      keymaps, low-level terminal I/O, etc. However, this document is concerned
-      only with the extension language and does not address these other features
-      of the S-Lang library. For information about the other components of the
-      library, the reader is referred to the S-Lang Library C Programmer's
-      Guide.
-    '';
-    homepage = "http://www.jedsoft.org/slang/";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ AndersonTorres ];
-    mainProgram = "slsh";
-    platforms = platforms.unix;
+  meta = {
+    description = "Shader language compiler and LSP maintained by khronos";
+    homepage = "https://shader-slang.com/";
+    license = lib.licenses.asl20-llvm;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    mainProgram = "slangc";
   };
 }
