From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] milu: modernize
Date: Mon, 10 Mar 2025 23:25:06 +0000
Message-ID: <388845.patch.7e41da72a0aa@nixpkgs.nixlore.dev>
In-Reply-To: <388845@nixpkgs.nixlore.dev>
References: <388845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388845/commits/7e41da72a0aa39c2dc86071ea695fb027fc9c58d
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/milu/package.nix | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mi/milu/package.nix b/pkgs/by-name/mi/milu/package.nix
index 0bbf71a24223..c77fd35ad05b 100644
--- a/pkgs/by-name/mi/milu/package.nix
+++ b/pkgs/by-name/mi/milu/package.nix
@@ -5,6 +5,7 @@
   unzip,
   pkg-config,
   glib,
+  llvm,
   llvmPackages,
 }:
 
@@ -13,38 +14,44 @@ stdenv.mkDerivation {
   version = "2016-05-09";
 
   src = fetchFromGitHub {
-    sha256 = "14cglw04cliwlpvw7qrs6rfm5sv6qa558d7iby5ng3wdjcwx43nk";
-    rev = "b5f2521859c0319d321ad3c1ad793b826ab5f6e1";
-    repo = "Milu";
     owner = "yuejia";
+    repo = "Milu";
+    rev = "b5f2521859c0319d321ad3c1ad793b826ab5f6e1";
+    hash = "sha256-0w7SOZONj2eLX/E0VIrCZutSXTY648P3pTxSRgCnj5E=";
   };
 
   hardeningDisable = [ "format" ];
 
   preConfigure = ''
-    sed -i 's#/usr/bin/##g' Makefile
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp bin/milu $out/bin
+    substituteInPlace Makefile \
+      --replace-fail /usr/bin/ "" \
+      --replace-fail bin/milu $out/bin/milu
   '';
 
   nativeBuildInputs = [
     pkg-config
     unzip
   ];
+
   buildInputs = [
     glib
+    llvm.dev
     llvmPackages.libclang
   ];
 
+  preBuild = ''
+    mkdir -p $out/bin
+  '';
+
   env.NIX_CFLAGS_COMPILE = toString [
     "-Wno-incompatible-pointer-types"
     "-Wno-implicit-function-declaration"
     "-Wno-error=int-conversion"
   ];
 
+  # `make all` already installs the binaries
+  dontInstall = true;
+
   meta = {
     description = "Higher Order Mutation Testing Tool for C and C++ programs";
     homepage = "https://github.com/yuejia/Milu";
