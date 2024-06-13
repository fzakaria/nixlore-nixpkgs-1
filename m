From: "imad.nyc" <me@imad.nyc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] compilation for x86 that creates a x86 binary
Date: Thu, 13 Jun 2024 17:37:48 +0000
Message-ID: <319618.patch.e78bfd5607c2@nixpkgs.nixlore.dev>
In-Reply-To: <319618@nixpkgs.nixlore.dev>
References: <319618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319618/commits/e78bfd5607c26df594e6a4063df0fa1650bc8ad4
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lib25519/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/lib25519/package.nix b/pkgs/by-name/li/lib25519/package.nix
index 6fa7a0be3ffb..818adddc0b9c 100644
--- a/pkgs/by-name/li/lib25519/package.nix
+++ b/pkgs/by-name/li/lib25519/package.nix
@@ -5,6 +5,7 @@
   fetchzip,
   librandombytes,
   libcpucycles,
+  system ? builtins.currentSystem 
 }:
 stdenv.mkDerivation (prev: {
   pname = "lib25519";
@@ -26,20 +27,22 @@ stdenv.mkDerivation (prev: {
 
   # NOTE: lib25519 uses a custom Python `./configure`: it does not expect standard
   # autoconfig --build --host etc. arguments: disable
-  #configurePlatforms = [ ];
+  configurePlatforms = [ ];
 
-   configurePhase = ''
-        runHook preConfigure
-     pwd; ./configure --host=arm64 --prefix=$out
-        runHook postConfigure
-   '';
+   # configurePhase = ''
+   #  runHook preConfigure
+   #  pwd; ./configure --host=${system} --prefix=$out 
+   #  # pwd; ./configure --host=arm64 --prefix=$out 
+   #  # echo "ISTHISBEINGCALLED"; ./configure --prefix=$out 
+   #  runHook postConfigure
+   # '';
 
   # NOTE: the librandombytes library has required specific CFLAGS defined:
   # https://randombytes.cr.yp.to/librandombytes-20240318/compilers/default.html
   # - `-Qunused-arguments` suppress clang warning
   env.NIX_CFLAGS_COMPILE = toString (lib.optionals stdenv.cc.isClang [ "-Qunused-arguments" ]);
 
-  patches = [ ./environment-variable-tools.patch ];
+  # patches = [ ./environment-variable-tools.patch ];
 
   nativeBuildInputs = [ python3 ];
   buildInputs = [
