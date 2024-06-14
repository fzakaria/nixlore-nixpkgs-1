From: "t-gebauer" <t-gebauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: primus uses old version of nvidia driver marked as broken
Date: Fri, 14 Jun 2024 14:40:39 +0000
Message-ID: <306786.c2168190638@nixpkgs.nixlore.dev>
In-Reply-To: <306786@nixpkgs.nixlore.dev>
References: <306786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306786#issuecomment-2168190638
X-GitHub-Login: t-gebauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround I pinned the kernel to version 6.1. That should also work for `primus`.

However, the usual `boot.kernelPackages` way does not work (why?).
But overriding the default `linuxPackages` attribute with an overlay works:
```nix
  # boot.kernelPackages = pkgs.linuxPackages_6_1; # Has no effect on the issue
  nixpkgs.overlays = [
    (self: super: { linuxPackages = super.linuxPackages_6_1; })
  ];
```
