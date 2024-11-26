From: "zutesuit" <neilsalvesen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ninvaders: init at 0.1.1
Date: Tue, 26 Nov 2024 17:07:42 +0000
Message-ID: <359342.patch.27b65f6acb29@nixpkgs.nixlore.dev>
In-Reply-To: <359342@nixpkgs.nixlore.dev>
References: <359342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359342/commits/27b65f6acb29b9ddfae53edd2bae73cb46278a2c
X-GitHub-Login: zutesuit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/ninvaders/package.nix | 82 ++++++++++++++++++++++-----
 pkgs/top-level/default.nix            |  9 ++-
 2 files changed, 77 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ni/ninvaders/package.nix b/pkgs/by-name/ni/ninvaders/package.nix
index 089fa5478a0d..0a7619fb2123 100644
--- a/pkgs/by-name/ni/ninvaders/package.nix
+++ b/pkgs/by-name/ni/ninvaders/package.nix
@@ -1,25 +1,81 @@
-{ lib, stdenv, fetchFromGitHub, cmake, ncurses }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ncurses,
+}:
 
 stdenv.mkDerivation rec {
   pname = "ninvaders";
-  version = "0.1.2";
+  version = "0.1.1";
 
   src = fetchFromGitHub {
-    owner = "sf-refugees";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "1wmwws1zsap4bfc2439p25vnja0hnsf57k293rdxw626gly06whi";
+    owner = "TheZ3ro";
+    repo = "ninvaders";
+    rev = "c6ab411";  # Pinned to the latest commit
+    sha256 = "091n36vp0c43jgmdfigx24yjk2w67myb89h2zkh26z75f1y6lr41";
   };
 
-  nativeBuildInputs = [ cmake ];
+  # sourceRoot = "ninvaders-master";
+
+  postUnpack = ''
+    echo "Source directory:"
+    ls -la
+  '';
+
   buildInputs = [ ncurses ];
 
+  patchPhase = ''
+    sed -i 's/^int /extern int /' aliens.h ufo.h # Adjust paths as needed
+    echo "Added extern to global variables"
+
+    # Define global variables in their corresponding source files
+    echo "int alienshotx[10], alienshoty[10], alienshotnum, lowest_ship[10], bunker[4][81];" >> aliens.c
+    echo "int alienBlock[5][10], shipnum;" >> aliens.c
+    echo "int skill_level, level, weite;" >> nInvaders.c
+    #echo "int ufo;" >> ufo.c
+    echo "Ufo ufo;" >> ufo.c
+    echo "HighScore highscore;" >> highscore.c
+
+    # Fix array bounds in aliens.c
+    sed -i 's/for (k=0;k<11;k++)/for (k=0;k<10;k++)/' aliens.c
+  '';
+
+  # Explicitly define the build phase to handle `Makefile` placeholders
+  #configurePhase = ''
+  # if [-f MakeFile ]; then
+  #  substituteInPlace Makefile \
+  #   --subst-var CC --subst-var-by ${stdenv.cc} \
+  #  --subst-var CFLAGS --subst-var-by "-I${ncurses.dev}/include" \
+  # --subst-var LIBS --subst-var-by "-L${ncurses.out}/lib -lncurses";
+  #fi
+  #'';
+
+  configurePhase = ''
+    chmod +x ./configure
+    ./configure --prefix=$out \
+
+      CC=${stdenv.cc} \
+      CFLAGS="-I${ncurses.dev}/include" \
+      LDFLAGS="-L${ncurses.out}/lib -lncurses"
+  '';
+
+  buildPhase = ''
+    make CFLAGS="-g -O2 -fcommon -Wno-stringop-overflow -Wno-unused-result"
+  '';
+
+  installPhase = ''
+    #mkdir -p $out/bin
+    #cp nInvaders $out/bin/
+    runHook preInstall
+    install -Dm755 nInvaders -t $out/bin
+    runHook postInstall
+  '';
+
   meta = with lib; {
-    description = "Space Invaders clone based on ncurses";
-    mainProgram = "ninvaders";
-    homepage = "https://ninvaders.sourceforge.net/";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ _1000101 ];
-    platforms = platforms.all;
+    description = "A Space Invaders Clone based on ncurses";
+    homepage = "https://github.com/TheZ3ro/ninvaders";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ zutesuit ];
   };
 }
diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 5c224802d5bf..71d420b66501 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -49,6 +49,13 @@ let # Rename the function arguments
 in let
   lib = import ../../lib;
 
+
+  #inherit (lib )callPackage;
+  callPackage = lib.callPackageWith pkgs;
+  ninvaders = callPackage ../by-name/ni/ninvaders/package.nix {};
+
+
+
   inherit (lib) throwIfNot;
 
   checked =
@@ -141,4 +148,4 @@ in let
 
   pkgs = boot stages;
 
-in checked pkgs
+in checked pkgs 
