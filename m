From: "Corsin Pfister" <corsin.pfister@valora.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] petsc: Specify mpi executable path as build flag
Date: Sun, 24 Nov 2024 16:21:33 +0000
Message-ID: <358754.patch.04ca16651fee@nixpkgs.nixlore.dev>
In-Reply-To: <358754@nixpkgs.nixlore.dev>
References: <358754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358754/commits/04ca16651fee78df70408b58aa2d4cfa8f5ba64d
X-GitHub-Login: corsinpfister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index ebe5564441ca..8f834e8ae18b 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -62,6 +62,7 @@ stdenv.mkDerivation rec {
     "--CC=mpicc"
     "--with-cxx=mpicxx"
     "--with-fc=mpif90"
+    "--with-mpiexec=${mpi}/bin/mpiexec"
   ] ++ lib.optionals (mpiSupport && withParmetis) [
     "--with-metis=1"
     "--with-metis-dir=${metis}"
