From: "Olivia Crain" <olivia@olivia.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fftwQuad: Mark unsupported on aarch64
Date: Wed, 24 Jan 2024 18:08:21 +0000
Message-ID: <283554.patch.94847c9734c6@nixpkgs.nixlore.dev>
In-Reply-To: <283554@nixpkgs.nixlore.dev>
References: <283554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283554/commits/94847c9734c654abd493546e3643c6fb86c0eb11
X-GitHub-Login: oliviacrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gcc.gnu.org/onlinedocs/gcc/Floating-Types.html
https://fftw.org/fftw3_doc/Precision.html

Building fftw with quad precision requires libquadmath via gfortran. On
aarch64, libquadmath is not supported due to GCC's __float128 type not
being supported on that platform.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/fftw/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/fftw/default.nix b/pkgs/development/libraries/fftw/default.nix
index 7c06a346e4bb..86cdb8107eb2 100644
--- a/pkgs/development/libraries/fftw/default.nix
+++ b/pkgs/development/libraries/fftw/default.nix
@@ -85,5 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
       }.${precision}
     ];
     platforms = platforms.unix;
+    # quad-precision requires libquadmath from gfortran, but libquadmath is not supported on aarch64
+    badPlatforms = lib.optionals (precision == "quad-precision") platforms.aarch64;
   };
 })
