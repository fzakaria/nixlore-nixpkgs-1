From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] erofs-utils: set explicit MAX_BLOCK_SIZE
Date: Tue, 17 Oct 2023 15:19:05 +0000
Message-ID: <261661.patch.3e980612c622@nixpkgs.nixlore.dev>
In-Reply-To: <261661@nixpkgs.nixlore.dev>
References: <261661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261661/commits/3e980612c622c413460df3f216a6f2b73bd54841
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eliminates an impurity through sysconf(_SC_PAGESIZE) when the setting is not specified
---
 pkgs/tools/filesystems/erofs-utils/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/erofs-utils/default.nix b/pkgs/tools/filesystems/erofs-utils/default.nix
index 68dd0b9fc26c..d1daee70967f 100644
--- a/pkgs/tools/filesystems/erofs-utils/default.nix
+++ b/pkgs/tools/filesystems/erofs-utils/default.nix
@@ -25,7 +25,9 @@ stdenv.mkDerivation rec {
   buildInputs = [ util-linux lz4 zlib ]
     ++ lib.optionals fuseSupport [ fuse ];
 
-  configureFlags = lib.optionals fuseSupport [ "--enable-fuse" ];
+  configureFlags = [
+    "MAX_BLOCK_SIZE=4096"
+  ] ++ lib.optional fuseSupport "--enable-fuse";
 
   meta = with lib; {
     description = "Userspace utilities for linux-erofs file system";
