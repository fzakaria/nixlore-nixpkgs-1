From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erofs-utils: fix filesystem corruption issues
Date: Tue, 17 Oct 2023 21:59:45 +0000
Message-ID: <261661.c1767256696@nixpkgs.nixlore.dev>
In-Reply-To: <261661@nixpkgs.nixlore.dev>
References: <261661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261661#issuecomment-1767256696
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected the failure to find the label, and now I know what the issue is.
This is indeed a separate issue that is introduced with v1.7, specifically https://github.com/erofs/erofs-utils/commit/8ee2e591dfd6a9ef99de40954c28da65ba9275c4
I am running this on an Apple Silicon MacBook Pro, with `CONFIG_ARM64_16K_PAGES=y` kernel setting, which leads to the erofs-utils built on this system producing images with 16K block size, which can't be read by the VM which has `CONFIG_ARM64_4K_PAGES=y`.

To fix this on my system (and fix a definite reproducibility issue in erofs-utils 1.7), I had to add:

```diff
diff --git a/pkgs/tools/filesystems/erofs-utils/default.nix b/pkgs/tools/filesystems/erofs-utils/default.nix
index 68dd0b9fc26c..5bce003172d8 100644
--- a/pkgs/tools/filesystems/erofs-utils/default.nix
+++ b/pkgs/tools/filesystems/erofs-utils/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ util-linux lz4 zlib ]
     ++ lib.optionals fuseSupport [ fuse ];
 
-  configureFlags = lib.optionals fuseSupport [ "--enable-fuse" ];
+  configureFlags = lib.optionals fuseSupport [ "--enable-fuse" "MAX_BLOCK_SIZE=4096"];
 
   meta = with lib; {
     description = "Userspace utilities for linux-erofs file system";
