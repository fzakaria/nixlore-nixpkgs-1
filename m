From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Mon, 23 Feb 2026 07:48:39 +0000
Message-ID: <376299.rc2839472461@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc2838501620@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc2838501620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2839472461
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/hooks/default.nix b/pkgs/by-name/bu/bun/hooks/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +    ];
> +    extendDrvArgs =
> +      finalAttrs:
> +      lib.fetchers.withNormalizedHash { } (
> +        {
> +          name ?
> +            lib.optionalString (args ? "pname" && args ? "version") "${args.pname}-${args.version}-"
> +            + "bun-deps.tar.gz",

I will make people forced to use pname and version, about the name it needs to have explicit -bun-deps.tar.gz added to it so the config hook can work.
