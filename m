From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nvidia: add nvidia_dc_565 drivers
Date: Tue, 10 Dec 2024 19:59:56 +0000
Message-ID: <363367.rc1878750803@nixpkgs.nixlore.dev>
In-Reply-To: <363367.r2493448960@nixpkgs.nixlore.dev>
References: <363367@nixpkgs.nixlore.dev> <363367.r2493448960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363367#discussion_r1878750803
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
> @@ -9,7 +9,11 @@ unpackManually() {
>  
>  
>  unpackFile() {
> -    sh $src -x || unpackManually
> +    if [ -x $src ];then

Are you sure this works? Since the run files are downloaded as flat files they don't have attributes:

```console
  File: /nix/store/n8vsxbg1v0lc5jv31p4by1izlcd0mi87-NVIDIA-Linux-x86_64-565.77.run
  Size: 339246825       Blocks: 662592     IO Block: 4096   regular file
Device: 0,34    Inode: 270457474   Links: 2
Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
Access: 2024-12-05 19:48:26.000000000 +0100
Modify: 1970-01-01 01:00:01.000000000 +0100
Change: 2024-12-06 14:07:17.733459032 +0100
 Birth: 2024-12-05 19:48:31.597187438 +0100
```
