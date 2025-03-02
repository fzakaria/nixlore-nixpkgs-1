From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rott: refactor
Date: Sun, 02 Mar 2025 20:59:00 +0000
Message-ID: <386473.patch.fa72edbde75f@nixpkgs.nixlore.dev>
In-Reply-To: <386473@nixpkgs.nixlore.dev>
References: <386473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386473/commits/fa72edbde75f4f75a73266f82ee39e65513a5730
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rott/package.nix | 38 ++++++++++----------------------
 1 file changed, 12 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/ro/rott/package.nix b/pkgs/by-name/ro/rott/package.nix
index 40ffb1fe3831..a1b39f27c196 100644
--- a/pkgs/by-name/ro/rott/package.nix
+++ b/pkgs/by-name/ro/rott/package.nix
@@ -2,33 +2,19 @@
   stdenv,
   lib,
   fetchurl,
-  writeShellScript,
   SDL_compat,
   SDL_mixer,
   makeDesktopItem,
   copyDesktopItems,
-  runtimeShell,
   buildShareware ? false,
 }:
-
-let
-  # Allow the game to be launched from a user's PATH and load the game data from the user's home directory.
-  launcher = writeShellScript "rott" ''
-    set -eEuo pipefail
-    dir=$HOME/.rott/data
-    test -e $dir || mkdir -p $dir
-    cd $dir
-    exec @out@/libexec/rott "$@"
-  '';
-
-in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "rott";
   version = "1.1.2";
 
   src = fetchurl {
-    url = "https://icculus.org/rott/releases/${pname}-${version}.tar.gz";
-    sha256 = "1zr7v5dv2iqx40gzxbg8mhac7fxz3kqf28y6ysxv1xhjqgl1c98h";
+    url = "https://icculus.org/rott/releases/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    hash = "sha256-ECUW6MMS9rC79sYj4fAcv7vDFKzorf4fIB1HsVvZJ/8=";
   };
 
   nativeBuildInputs = [ copyDesktopItems ];
@@ -38,7 +24,9 @@ stdenv.mkDerivation rec {
     SDL_mixer
   ];
 
-  sourceRoot = "rott-${version}/rott";
+  enableParallelBuilding = true;
+
+  sourceRoot = "rott-${finalAttrs.version}/rott";
 
   makeFlags = [
     "SHAREWARE=${if buildShareware then "1" else "0"}"
@@ -47,9 +35,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    install -Dm555 -t $out/libexec rott
-    install -Dm555 ${launcher} $out/bin/${launcher.name}
-    substituteInPlace $out/bin/rott --subst-var out
+    install -Dm755 -t $out/bin rott
 
     runHook postInstall
   '';
@@ -63,12 +49,12 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  meta = with lib; {
+  meta = {
     description = "SDL port of Rise of the Triad";
     mainProgram = "rott";
     homepage = "https://icculus.org/rott/";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ sander ];
-    platforms = platforms.all;
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ sander ];
+    platforms = lib.platforms.all;
   };
-}
+})
