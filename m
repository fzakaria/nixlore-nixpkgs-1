From: "test" <lunaticare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unionfs-fuse: add Darwin support
Date: Wed, 23 Apr 2025 21:30:18 +0000
Message-ID: <401242.patch.4abe2d1a368b@nixpkgs.nixlore.dev>
In-Reply-To: <401242@nixpkgs.nixlore.dev>
References: <401242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401242/commits/4abe2d1a368ba315c846437df6a7de9a1cf5e549
X-GitHub-Login: lunaticare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unionfs-fuse/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unionfs-fuse/package.nix b/pkgs/by-name/un/unionfs-fuse/package.nix
index 044d53d94784..8fec54cf1dda 100644
--- a/pkgs/by-name/un/unionfs-fuse/package.nix
+++ b/pkgs/by-name/un/unionfs-fuse/package.nix
@@ -6,8 +6,12 @@
   cmake,
   pkg-config,
   fuse3,
+  fuse,
 }:
 
+let
+  fuseCustom = if stdenv.hostPlatform.isDarwin then fuse else fuse3;
+in
 stdenv.mkDerivation rec {
   pname = "unionfs-fuse";
   version = "3.6";
@@ -29,14 +33,16 @@ stdenv.mkDerivation rec {
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace CMakeLists.txt \
-      --replace '/usr/local/include/osxfuse/fuse' '${lib.getDev fuse3}/include/fuse'
+      --replace '/usr/local/include/osxfuse/fuse' '${lib.getDev fuseCustom}/include/fuse'
   '';
 
   nativeBuildInputs = [
     cmake
     pkg-config
   ];
-  buildInputs = [ fuse3 ];
+  buildInputs = [
+    fuseCustom
+  ];
 
   # Put the unionfs mount helper in place as mount.unionfs-fuse. This makes it
   # possible to do:
@@ -54,7 +60,6 @@ stdenv.mkDerivation rec {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    broken = stdenv.hostPlatform.isDarwin;
     description = "FUSE UnionFS implementation";
     homepage = "https://github.com/rpodgorny/unionfs-fuse";
     license = lib.licenses.bsd3;
