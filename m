From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] quantum-espresso: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 09:08:23 +0000
Message-ID: <601206.patch.164365b2f38a@nixpkgs.nixlore.dev>
In-Reply-To: <601206@nixpkgs.nixlore.dev>
References: <601206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601206/commits/164365b2f38a7b2a5462f6b9d7328ca9ef32179f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quantum-espresso/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/quantum-espresso/package.nix b/pkgs/by-name/qu/quantum-espresso/package.nix
index 29274771c505..442646b83899 100644
--- a/pkgs/by-name/qu/quantum-espresso/package.nix
+++ b/pkgs/by-name/qu/quantum-espresso/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitLab,
   fetchFromGitHub,
+  bashNonInteractive,
   git,
   cmake,
   gfortran,
@@ -94,14 +95,20 @@ stdenv.mkDerivation rec {
 
   passthru = { inherit mpi; };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     gfortran
     git
     pkg-config
-  ];
+  ]
+  # MPI compiler wrappers for FindMPI
+  ++ lib.optional enableMpi mpi;
 
   buildInputs = [
+    bashNonInteractive # Shebangs of the PWgui scripts
     fftw
     blas
     lapack
