From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Wed, 15 Oct 2025 03:18:30 +0000
Message-ID: <404233.rc2431001056@nixpkgs.nixlore.dev>
In-Reply-To: <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2431001056
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -111,38 +114,139 @@ rec {
> [...]
> +
> +  gnuOptionFormat =
> +    optionName:
> +    let
> +      shortFormat = {
> +        option = "-${optionName}";
> +        sep = "";
> +        skipBool = true;

Would it be better to embed these as defaults in the arguments to `toCommandLine`, so you don't need to specify them over? Writing out `optionName: (lib.cli.gnuOptionFormat optionName) // { ... }` is also a bit clunky...
