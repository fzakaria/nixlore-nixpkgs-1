From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] globalarrays: fix build with gcc-14
Date: Sun, 19 Jan 2025 19:34:39 +0000
Message-ID: <375137.patch.ce7fcd3d69de@nixpkgs.nixlore.dev>
In-Reply-To: <375137@nixpkgs.nixlore.dev>
References: <375137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375137/commits/ce7fcd3d69de68edce71928f01ed7d1b0269cdef
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/globalarrays/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gl/globalarrays/package.nix b/pkgs/by-name/gl/globalarrays/package.nix
index 8ebc40a02561..b2687696f1eb 100644
--- a/pkgs/by-name/gl/globalarrays/package.nix
+++ b/pkgs/by-name/gl/globalarrays/package.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation rec {
     openssh
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
   preConfigure = ''
     configureFlagsArray+=( "--enable-i8" \
                            "--with-mpi" \
