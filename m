From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreboot-toolchain:replace `withAda` with `languages`
Date: Sat, 17 May 2025 13:58:07 +0000
Message-ID: <407978.patch.1cae636e6546@nixpkgs.nixlore.dev>
In-Reply-To: <407978@nixpkgs.nixlore.dev>
References: <407978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407978/commits/1cae636e6546b729fd92bd3736beb131a4458990
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/coreboot-toolchain/default.nix            | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
index a0d9a450ff55..6bb1b6173814 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/default.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
@@ -21,7 +21,10 @@ let
         perl,
         stdenvNoCC,
         zlib,
-        withAda ? true,
+        languages ? [
+          "c"
+          "ada"
+        ],
       }:
 
       stdenvNoCC.mkDerivation (finalAttrs: {
@@ -50,7 +53,7 @@ let
         buildInputs = [
           flex
           zlib
-          (if withAda then gnat else gcc)
+          (if builtins.elem "ada" languages then gnat else gcc)
         ];
 
         enableParallelBuilding = true;
@@ -71,7 +74,7 @@ let
 
         buildPhase = ''
           export CROSSGCC_VERSION=$(cat .crossgcc_version)
-          make crossgcc-${arch} CPUS=$NIX_BUILD_CORES DEST=$out
+          make crossgcc-${arch} CPUS=$NIX_BUILD_CORES DEST=$out BUILDGCC_OPTIONS="-l ${lib.strings.concatStringsSep "," languages}"
         '';
 
         meta = with lib; {
