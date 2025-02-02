From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs-kernel-2.3.0: not possible to build using kernel 6.13
Date: Sun, 02 Feb 2025 13:24:46 +0000
Message-ID: <378790.c2629395640@nixpkgs.nixlore.dev>
In-Reply-To: <378790@nixpkgs.nixlore.dev>
References: <378790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378790#issuecomment-2629395640
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fyi according ZFS 2.3.0 release

```
Supported Platforms:

    Linux kernels 4.18 - 6.12,
```

Error log prints the same, so I am unsure what nixpks maintainer should do?


IMHO you should try switching to a supported kernel with
```
boot.kernelPackages = pkgs.linuxPackages;
```
Or you might try ZFS git builds if unsupported setups are okay for you and you don't care running dev versions.

But according the upstream 6.13 PR, something crashes on master, so I would count it as not working
