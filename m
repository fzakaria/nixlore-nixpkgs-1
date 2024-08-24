From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/39] python312Packages.py-libzfs: modernize
Date: Sat, 24 Aug 2024 00:37:11 +0000
Message-ID: <336899.patch.d8d377ecbb72@nixpkgs.nixlore.dev>
In-Reply-To: <336899@nixpkgs.nixlore.dev>
References: <336899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336899/commits/d8d377ecbb7270d9c3dfb273c2b6d40a0679110e
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-libzfs/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/py-libzfs/default.nix b/pkgs/development/python-modules/py-libzfs/default.nix
index ce976862ea25..b66839c0722f 100644
--- a/pkgs/development/python-modules/py-libzfs/default.nix
+++ b/pkgs/development/python-modules/py-libzfs/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch2,
+  setuptools,
   cython_0,
   zfs,
 }:
@@ -27,16 +28,16 @@ buildPythonPackage rec {
     })
   ];
 
-  nativeBuildInputs = [ cython_0 ];
+  build-system = [ cython_0 ];
   buildInputs = [ zfs ];
 
   # Passing CFLAGS in configureFlags does not work, see https://github.com/truenas/py-libzfs/issues/107
   postPatch = lib.optionalString stdenv.isLinux ''
     substituteInPlace configure \
-      --replace \
+      --replace-fail \
         'CFLAGS="-DCYTHON_FALLTHROUGH"' \
         'CFLAGS="-DCYTHON_FALLTHROUGH -I${zfs.dev}/include/libzfs -I${zfs.dev}/include/libspl"' \
-      --replace 'zof=false' 'zof=true'
+      --replace-fail 'zof=false' 'zof=true'
   '';
 
   pythonImportsCheck = [ "libzfs" ];
