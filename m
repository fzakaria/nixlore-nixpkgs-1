From: "benys" <benys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/etc-overlay: make the etc overlay compatible with nixos-enter and nixos-install
Date: Thu, 12 Dec 2024 05:43:47 +0000
Message-ID: <364239.c2537865970@nixpkgs.nixlore.dev>
In-Reply-To: <364239@nixpkgs.nixlore.dev>
References: <364239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364239#issuecomment-2537865970
X-GitHub-Login: benys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this error:
```
installing the boot loader...
remounting /etc...
mktemp: failed to create directory via template ‘/tmp/nixos-etc-metadata.XXXXXXXXXX’: No such file or directory
mount: /nix/store/wfk93a6hd6p7rnhyykiyz6qpm3z6mr0a-etc-metadata.erofs: can't find in /etc/fstab.
mount: /etc: wrong fs type, bad option, bad superblock on overlay, missing codepage or helper program, or other error.
       dmesg(1) may have more information after failed mount system call.
Activation script snippet 'etc' failed (32)
warning: /root/.nix-defexpr/channels exists, but channels have been disabled.
warning: /nix/var/nix/profiles/per-user/root/channels exists, but channels have been disabled.
Due to https://github.com/NixOS/nix/issues/9574, Nix may still use these channels when NIX_PATH is unset.
Delete the above directory or director
```

after update this patch:
```
installing the boot loader...
remounting /etc...
mktemp: failed to create directory via template ‘/tmp/nixos-etc-metadata.XXXXXXXXXX’: No such file or directory
mount: /nix/store/jkx93j7a9g4hf17fkl61ikf98cjm27vp-etc-metadata.erofs: can't find in /etc/fstab.
mount: /etc: wrong fs type, bad option, bad superblock on overlay, missing codepage or helper program, or other error.
       dmesg(1) may have more information after failed mount system call.
Activation script snippet 'etc' failed (32)
warning: /root/.nix-defexpr/channels exists, but channels have been disabled.
warning: /nix/var/nix/profiles/per-user/root/channels exists, but channels have been disabled.
Due to https://github.com/NixOS/nix/issues/9574, Nix may still use these channels when NIX_PATH is unset.
Delete the above directory or directories to prevent this.
Error: Failed to parse os-release

Caused by:
    0: Failed to read /etc/os-release
    1: No such file or directory (os error 2)
```


After creating tmp folder int mout - it works.
Maybe you should investigate this, and add tmp folder creation?
