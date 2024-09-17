From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lammps: use PYTHON package by default
Date: Tue, 17 Sep 2024 12:48:00 +0000
Message-ID: <342532.patch.b9d665c1fcdf@nixpkgs.nixlore.dev>
In-Reply-To: <342532@nixpkgs.nixlore.dev>
References: <342532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342532/commits/b9d665c1fcdff407ee5ae59b4de8c9dda89ec50b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes this warning by PyLammps go away:

> WARNING: run thermo data not captured since PYTHON LAMMPS package is not enabled
---
 .../science/molecular-dynamics/lammps/default.nix             | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/molecular-dynamics/lammps/default.nix b/pkgs/applications/science/molecular-dynamics/lammps/default.nix
index 40529487b655..bd88387a1ce8 100644
--- a/pkgs/applications/science/molecular-dynamics/lammps/default.nix
+++ b/pkgs/applications/science/molecular-dynamics/lammps/default.nix
@@ -6,6 +6,7 @@
 , fftw
 , blas
 , lapack
+, python3
 , cmake
 , autoAddDriverRunpath
 , pkg-config
@@ -36,6 +37,7 @@
   ML-SNAP = true;
   SRD = true;
   REAXFF = true;
+  PYTHON = true;
 }
 # Extra cmakeFlags to add as "-D${attr}=${value}"
 , extraCmakeFlags ? {}
@@ -87,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     blas
     lapack
     gzip
-  ] ++ extraBuildInputs
+  ] ++ lib.optionals packages.PYTHON [ python3 ] ++ extraBuildInputs
   ;
 
   postInstall = ''
