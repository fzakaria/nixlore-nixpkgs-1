From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] adiso2: override hdf5-mpi with mpi
Date: Tue, 06 May 2025 11:08:34 +0000
Message-ID: <404613.patch.178cabec1a4d@nixpkgs.nixlore.dev>
In-Reply-To: <404613@nixpkgs.nixlore.dev>
References: <404613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404613/commits/178cabec1a4d62eb19e409c622a9314f2f6d2354
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adios2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ad/adios2/package.nix b/pkgs/by-name/ad/adios2/package.nix
index 08120d9f2a34..6dc9083f41dd 100644
--- a/pkgs/by-name/ad/adios2/package.nix
+++ b/pkgs/by-name/ad/adios2/package.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
       bzip2
       lz4
       c-blosc2
-      hdf5-mpi
+      (hdf5-mpi.override { inherit mpi; })
       libfabric
       libpng
       libsodium
