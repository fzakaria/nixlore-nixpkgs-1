From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] unionfs-fuse: fix fuse path
Date: Tue, 17 Sep 2024 21:40:38 +0000
Message-ID: <342653.patch.eeb94ed42c41@nixpkgs.nixlore.dev>
In-Reply-To: <342653@nixpkgs.nixlore.dev>
References: <342653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342653/commits/eeb94ed42c4133f62f3faa98992c4240a190e284
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/unionfs-fuse/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/unionfs-fuse/default.nix b/pkgs/tools/filesystems/unionfs-fuse/default.nix
index 2518cfb24ba3..6f55dbe426a6 100644
--- a/pkgs/tools/filesystems/unionfs-fuse/default.nix
+++ b/pkgs/tools/filesystems/unionfs-fuse/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace CMakeLists.txt \
-      --replace '/usr/local/include/osxfuse/fuse' '${fuse}/include/fuse'
+      --replace '/usr/local/include/osxfuse/fuse' '${lib.getDev fuse}/include/fuse'
   '';
 
   nativeBuildInputs = [ cmake ];
