From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi: Latest kernel grew larger (again) than U-Boot allows
Date: Sat, 18 May 2024 02:33:13 +0000
Message-ID: <300328.c2118606054@nixpkgs.nixlore.dev>
In-Reply-To: <300328@nixpkgs.nixlore.dev>
References: <300328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300328#issuecomment-2118606054
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I have time, I'll work on figuring out which NixOS commit resulted in a larger kernel.

Brief findings so far:

```sh
$ cd /boot/nixos
$ ls -lh *Image
-rwxr-xr-x 1 root root 67M Apr 28 10:37 imgi3sal09fsdrqch0s3pfxsp85slr8z-linux-aarch64-unknown-linux-gnu-6.6.28-Image
-rwxr-xr-x 1 root root 62M Feb 16 08:38 wbz58n20ywjg3xqxj25j57mp51vqmnfs-linux-aarch64-unknown-linux-gnu-6.6.16-Image
```

I apply a local kernel patch (for reliable PCIe booting), so you won't file those exact files in Hydra.
