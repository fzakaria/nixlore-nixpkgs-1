From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chunkfs: 0.7 -> 0.8
Date: Fri, 18 Apr 2025 23:02:27 +0000
Message-ID: <399880.patch.14126b336b21@nixpkgs.nixlore.dev>
In-Reply-To: <399880@nixpkgs.nixlore.dev>
References: <399880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399880/commits/14126b336b217f7bd528a40910b894d950e3b7d0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chunkfs/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ch/chunkfs/package.nix b/pkgs/by-name/ch/chunkfs/package.nix
index 60efcdf47667..5b7dd92b1745 100644
--- a/pkgs/by-name/ch/chunkfs/package.nix
+++ b/pkgs/by-name/ch/chunkfs/package.nix
@@ -6,13 +6,13 @@
   fuse,
 }:
 
-stdenv.mkDerivation rec {
-  version = "0.7";
+stdenv.mkDerivation (finalAttrs: {
   pname = "chunkfs";
+  version = "0.8";
 
   src = fetchurl {
-    url = "https://chunkfs.florz.de/chunkfs_${version}.tar.gz";
-    sha256 = "4c168fc2b265a6ba34afc565707ea738f34375325763c0596f2cfa1c9b8d40f1";
+    url = "https://chunkfs.florz.de/chunkfs_${finalAttrs.version}.tar.xz";
+    hash = "sha256-HFv51ta2eNW9Qt9CUp2oTTlC8Lpwc1XKR/uYzMDfd88=";
   };
 
   buildInputs = [
@@ -32,8 +32,8 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "FUSE filesystems for viewing chunksync-style directory trees as a block device and vice versa";
-    homepage = "http://chunkfs.florz.de/";
+    homepage = "http://chunkfs.florz.de";
     license = lib.licenses.gpl2Plus;
-    platforms = with lib.platforms; linux;
+    platforms = lib.platforms.linux;
   };
-}
+})
