From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvdwxc: fix build with gcc-14
Date: Wed, 25 Dec 2024 14:33:10 +0000
Message-ID: <368133.patch.220d9afc4180@nixpkgs.nixlore.dev>
In-Reply-To: <368133@nixpkgs.nixlore.dev>
References: <368133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368133/commits/220d9afc41800c297dbc5e8887a0b42e73ebb761
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvdwxc/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libvdwxc/package.nix b/pkgs/by-name/li/libvdwxc/package.nix
index 63c47dc481a5..8b4d9b17b2d4 100644
--- a/pkgs/by-name/li/libvdwxc/package.nix
+++ b/pkgs/by-name/li/libvdwxc/package.nix
@@ -30,10 +30,12 @@ stdenv.mkDerivation rec {
     fftwMpi
   ];
 
+  # Required for compilation with gcc-14
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
   preConfigure = ''
     mkdir build && cd build
 
-    export PATH=$PATH:${mpi}/bin
     configureFlagsArray+=(
       --with-mpi=${lib.getDev mpi}
       CC=mpicc
