From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] prrte: 3.0.11 -> 4.0.0
Date: Tue, 27 May 2025 12:11:57 +0000
Message-ID: <411370.patch.935bdeab58ff@nixpkgs.nixlore.dev>
In-Reply-To: <411370@nixpkgs.nixlore.dev>
References: <411370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411370/commits/935bdeab58ff8e21985f8807693117e8cd6bb0c6
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prrte/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pr/prrte/package.nix b/pkgs/by-name/pr/prrte/package.nix
index 2001bd52dab0..f47af7ef4309 100644
--- a/pkgs/by-name/pr/prrte/package.nix
+++ b/pkgs/by-name/pr/prrte/package.nix
@@ -7,6 +7,7 @@
   automake,
   libtool,
   gitMinimal,
+  pkg-config,
   perl,
   python3,
   flex,
@@ -18,13 +19,13 @@
 
 stdenv.mkDerivation rec {
   pname = "prrte";
-  version = "3.0.11";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "openpmix";
     repo = "prrte";
     tag = "v${version}";
-    hash = "sha256-4JEh4N/38k0Xgp0CqnFipaEZlJBQr8nyxoncyz0/7yo=";
+    hash = "sha256-gLCRTymwNsQw8GzWe8rPzwjYs604pc3/vRC465luNnc=";
     fetchSubmodules = true;
   };
 
@@ -34,7 +35,7 @@ stdenv.mkDerivation rec {
   ];
 
   postPatch = ''
-    patchShebangs ./autogen.pl ./config
+    patchShebangs ./autogen.pl ./config ./src/util/prte-convert-help.py
 
     # This is needed for multi-node jobs.
     # mpirun/srun/prterun does not have "prted" in its path unless
@@ -50,6 +51,8 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     moveToOutput "bin/prte_info" "''${!outputDev}"
+    moveToOutput "bin/prte-info" "''${!outputDev}"
+
     # Fix a broken symlink, created due to FHS assumptions
     rm "$out/bin/pcc"
     ln -s ${lib.getDev pmix}/bin/pmixcc "''${!outputDev}"/bin/pcc
@@ -66,6 +69,7 @@ stdenv.mkDerivation rec {
     libtool
     flex
     gitMinimal
+    pkg-config
   ];
 
   buildInputs = [
@@ -75,12 +79,6 @@ stdenv.mkDerivation rec {
     pmix
   ];
 
-  # Setting this manually, required for RiscV cross-compile
-  configureFlags = [
-    "--with-pmix=${lib.getDev pmix}"
-    "--with-pmix-libdir=${lib.getLib pmix}/lib"
-  ];
-
   enableParallelBuilding = true;
 
   meta = {
