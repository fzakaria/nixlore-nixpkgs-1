From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rzip: fix build
Date: Sun, 02 Feb 2025 10:24:10 +0000
Message-ID: <378777.patch.17c1a57c962e@nixpkgs.nixlore.dev>
In-Reply-To: <378777@nixpkgs.nixlore.dev>
References: <378777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378777/commits/17c1a57c962eccb76649c61697a234e503ed324c
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pregenerated configure script is too old and fails with:

```
configure:658:1: error: return type defaults to 'int' [-Wimplicit-int]
  658 | main(){return(0);}
```
---
 pkgs/by-name/rz/rzip/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rz/rzip/package.nix b/pkgs/by-name/rz/rzip/package.nix
index cd2c4b42ba7a..b1bb25c7fb24 100644
--- a/pkgs/by-name/rz/rzip/package.nix
+++ b/pkgs/by-name/rz/rzip/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   fetchpatch,
   bzip2,
+  autoreconfHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -14,6 +15,8 @@ stdenv.mkDerivation rec {
     url = "mirror://samba/rzip/rzip-${version}.tar.gz";
     sha256 = "4bb96f4d58ccf16749ed3f836957ce97dbcff3e3ee5fd50266229a48f89815b7";
   };
+
+  nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ bzip2 ];
 
   patches = [
@@ -24,8 +27,6 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=implicit-int";
-
   meta = with lib; {
     homepage = "https://rzip.samba.org/";
     description = "Compression program";
