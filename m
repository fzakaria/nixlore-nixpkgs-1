From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Sun, 10 Mar 2024 23:28:24 +0000
Message-ID: <289593.rc1519010442@nixpkgs.nixlore.dev>
In-Reply-To: <289593.rc1500189510@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev> <289593.rc1500189510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1519010442
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-confinement.nix b/nixos/tests/systemd-confinement.nix
> @@ -80,6 +86,77 @@ import ./make-test-python.nix {
> [...]
> +          /run
> +          /run/systemd
> +          /run/systemd/incoming
> +          /sys
> +          /tmp
> +          /usr
> +          /var
> +          /var/tmp

Hm, searching on GitHub for [chroot-only language:Nix](https://github.com/search?q=chroot-only+language%3ANix&type=code) turns out that the chroot-only mode seems to be only used by a handful users (at least those making their source code available), so I guess the impact could be rather low, since switching those services to `DynamicUser` is also a conscious decision.
