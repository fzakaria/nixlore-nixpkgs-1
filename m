From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] crack_attack: remove
Date: Wed, 04 Dec 2024 09:16:33 +0000
Message-ID: <361708.patch.ad50609fbc7a@nixpkgs.nixlore.dev>
In-Reply-To: <361708@nixpkgs.nixlore.dev>
References: <361708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361708/commits/ad50609fbc7ae7106aad2c372479225a23f77df9
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://cdimage.debian.org/mirror/gnu.org/savannah/crack-attack near 20
years.
---
 .../crack-attack-1.1.14-gcc43.patch           | 10 -----
 .../crack-attack-1.1.14-glut.patch            | 10 -----
 pkgs/by-name/cr/crack_attack/package.nix      | 37 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 4 files changed, 1 insertion(+), 57 deletions(-)
 delete mode 100644 pkgs/by-name/cr/crack_attack/crack-attack-1.1.14-gcc43.patch
 delete mode 100644 pkgs/by-name/cr/crack_attack/crack-attack-1.1.14-glut.patch
 delete mode 100644 pkgs/by-name/cr/crack_attack/package.nix

diff --git a/pkgs/by-name/cr/crack_attack/crack-attack-1.1.14-gcc43.patch b/pkgs/by-name/cr/crack_attack/crack-attack-1.1.14-gcc43.patch
deleted file mode 100644
index fb2910d128ee..000000000000
--- a/pkgs/by-name/cr/crack_attack/crack-attack-1.1.14-gcc43.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- crack-attack-1.1.14/src/Game.h
-+++ crack-attack-1.1.14/src/Game.h
-@@ -34,6 +34,7 @@
- #include <climits>
- #include <cstdlib>
- #include <cmath>
-+#include <cstring>
- 
- #ifdef __MINGW32__
- #  include <windows.h>
diff --git a/pkgs/by-name/cr/crack_attack/crack-attack-1.1.14-glut.patch b/pkgs/by-name/cr/crack_attack/crack-attack-1.1.14-glut.patch
deleted file mode 100644
index 4daea4c53a28..000000000000
--- a/pkgs/by-name/cr/crack_attack/crack-attack-1.1.14-glut.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- crack-attack-1.1.14/src/Attack.cxx
-+++ crack-attack-1.1.14/src/Attack.cxx
-@@ -83,6 +83,7 @@
-   int height = -1, width = -1;
-   
-   player_name[0] = '\0';
-+  glutInit(&argc, argv);
-   parseCommandLine(argc, argv, mode, port, host_name, player_name, height, width);
-   run_crack_attack(mode, port, host_name, player_name, height, width);
- 
diff --git a/pkgs/by-name/cr/crack_attack/package.nix b/pkgs/by-name/cr/crack_attack/package.nix
deleted file mode 100644
index d3d347066462..000000000000
--- a/pkgs/by-name/cr/crack_attack/package.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib, stdenv, fetchurl, pkg-config, gtk2, libglut, SDL, SDL_mixer, libGLU, libGL, libXi, libXmu }:
-
-stdenv.mkDerivation rec {
-  pname = "crack-attack";
-  version = "1.1.14";
-
-  src = fetchurl {
-    url = "mirror://savannah/crack-attack/crack-attack-${version}.tar.gz";
-    sha256 = "1sakj9a2q05brpd7lkqxi8q30bccycdzd96ns00s6jbxrzjlijkm";
-  };
-
-  patches = [
-    ./crack-attack-1.1.14-gcc43.patch
-    ./crack-attack-1.1.14-glut.patch
-  ];
-
-  configureFlags = [
-    "--enable-sound=yes"
-    "--prefix=${placeholder "out"}"
-    "--datadir=${placeholder "out"}/share"
-  ];
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ gtk2 libglut SDL SDL_mixer libGLU libGL libXi libXmu ];
-
-  hardeningDisable = [ "format" ];
-  enableParallelBuilding = true;
-
-  meta = {
-    description = "Fast-paced puzzle game inspired by the classic Super NES title Tetris Attack!";
-    mainProgram = "crack-attack";
-    homepage = "https://www.nongnu.org/crack-attack/";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 34cb053b14af..4893b277d2fc 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -239,6 +239,7 @@ mapAliases {
   inherit (libsForQt5.mauiPackages) communicator; # added 2022-05-17
   concurrencykit = throw "'concurrencykit' has been renamed to/replaced by 'libck'"; # Converted to throw 2024-10-17
   containerpilot = throw "'containerpilot' has been removed from nixpkgs, as it was broken and unmaintained"; # Added 2024-06-09
+  crack_attack = throw "'crack_attack' has been removed due to lack of maintenance upstream."; # Added 2024-12-04
   crackmapexec = throw "'crackmapexec' has been removed as it was unmaintained. Use 'netexec' instead"; # 2024-08-11
   critcl = tclPackages.critcl; # Added 2024-10-02
   cudaPackages_10_0 = throw "CUDA 10.0 has been removed from Nixpkgs, as it is unmaintained upstream and depends on unsupported compilers"; # Added 2024-11-20
