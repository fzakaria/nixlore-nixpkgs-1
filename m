From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Support systemd-gpt-auto-root
Date: Fri, 09 Feb 2024 13:25:01 +0000
Message-ID: <282022.c1935924163@nixpkgs.nixlore.dev>
In-Reply-To: <282022@nixpkgs.nixlore.dev>
References: <282022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282022#issuecomment-1935924163
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> options.boot.initrd.rootFS = mkOption {
>  type = types.enum [ "fstab" "gpt-auto" ];
> };

This doesn't work.   `root=` parameter supports way more values!  like `root=/dev/vda2` `root=dhcpv6` `root=nfs` etc.

the `root=` parameter furthermore is also parsed by the kernel and NFS daemons. 

I personally use `root=tmpfs` in my own setup.
