From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: add AppArmor rules
Date: Wed, 05 Mar 2025 17:12:46 +0000
Message-ID: <386060.rc1981839665@nixpkgs.nixlore.dev>
In-Reply-To: <386060.rc1980658624@nixpkgs.nixlore.dev>
References: <386060@nixpkgs.nixlore.dev> <386060.rc1980658624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386060#discussion_r1981839665
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
> @@ -335,6 +335,24 @@ in
>            include ${cfg.lxcPackage}/etc/apparmor.d/lxc-containers
>          '';
>        };
> +      includes."abstractions/base" = ''

As explained in the Incus forum, that's the two of the [only includes](https://github.com/lxc/incus/blob/main/internal/server/apparmor/archive.go#L20) the `tar` template was importing, and putting this under `abstractions/nameservice` feels more wrong.
