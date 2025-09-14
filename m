From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sun, 14 Sep 2025 11:23:03 +0000
Message-ID: <398587.rc2347271242@nixpkgs.nixlore.dev>
In-Reply-To: <398587.rc2347226750@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.rc2347226750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2347271242
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/default.nix b/nixos/modules/services/networking/firewalld/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    ./service.nix
> +    ./settings.nix
> +    ./zone.nix
> +  ];
> +
> +  options.services.firewalld = {
> +    enable = lib.mkEnableOption "FirewallD";
> +    package = lib.mkPackageOption pkgs "firewalld" { };

> Is this common in Nixpkgs?

Not sure, but it's the intended way for [`mkPackageOption`](https://nixos.org/manual/nixos/unstable/#sec-option-declarations-util-mkPackageOption) to be used.

I only brought it up as I noticed you passed a capitalised name to `mkEnableOption` and an uncapitalised name to `mkPackageOption`; the inconsistency felt odd:

> Whether to enable FirewallD.

> The firewalld package to use.



---

>  I would prefer to keep this simple.

I completely agree, the convenience of `default` defaulting to the provided name is great.

I guess another alternative would be to use lowercase in both places.

Or, if you prefer for the name to be inconsistent between the `package` and `enable` option descriptions, that's also your choice 😁
