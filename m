From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Thu, 29 May 2025 20:28:05 +0000
Message-ID: <404233.rc2114699190@nixpkgs.nixlore.dev>
In-Reply-To: <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2114699190
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -145,4 +146,108 @@ rec {
> [...]
> +    optionFormat: attrs:
> +    let
> +      handlePair =
> +        k: v: if builtins.isList v then builtins.concatMap (handleOption k) v else handleOption k v;
> +
> +      handleOption = k: renderOption (optionFormat k) k;
> +
> +      renderOption =

kudos: nice code! very understandable
