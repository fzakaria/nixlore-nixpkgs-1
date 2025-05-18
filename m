From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{nix-gc, nix-optimise}: allow dates to be a list or str
Date: Sun, 18 May 2025 10:28:42 +0000
Message-ID: <405219.rc2094470953@nixpkgs.nixlore.dev>
In-Reply-To: <405219.patch.4f053b60ae26@nixpkgs.nixlore.dev>
References: <405219@nixpkgs.nixlore.dev> <405219.patch.4f053b60ae26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405219#discussion_r2094470953
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
> @@ -86,7 +86,11 @@ in
> [...]
>        script = "exec ${config.nix.package.out}/bin/nix-collect-garbage ${cfg.options}";
>        serviceConfig.Type = "oneshot";
> -      startAt = lib.optional cfg.automatic cfg.dates;
> +      startAt =
> +        if lib.isList cfg.dates then
> +          lib.optionals cfg.automatic cfg.dates
> +        else
> +          lib.optional cfg.automatic cfg.dates;

Then just say

```suggestion
      startAt = lib.optionals cfg.automatic cfg.dates;
```
