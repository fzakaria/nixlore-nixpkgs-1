From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Wed, 26 Feb 2025 03:48:30 +0000
Message-ID: <385143.rc1970859097@nixpkgs.nixlore.dev>
In-Reply-To: <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r1970859097
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -174,6 +252,233 @@ in
> [...]
> +                  Maximum number of rebuilds and switches that a specific nixpkgs version can stay alive.
> +
> +                  No limit if set to `null`.
> +
> +                  This defaults to `14` in order to avoid packages silently becoming infinitely old with
> +                  this module simply enabled.
> +                '';
> +                type = lib.types.nullOr lib.types.int;

```suggestion
                type = lib.types.nullOr lib.types.ints.positive;
```

I'm assuming this should either be `unsigned` (>= 0) or `positive` (> 0)?

Also, would it make sense to drop `nullOr` and use `0` to mean "no limit"?
