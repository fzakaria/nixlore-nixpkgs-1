From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Wed, 15 Oct 2025 03:22:40 +0000
Message-ID: <404233.rc2431005501@nixpkgs.nixlore.dev>
In-Reply-To: <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2431005501
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -111,38 +114,139 @@ rec {
> [...]
> -      render =
> +      handlePair =
> +        k: v: if builtins.isList v then builtins.concatMap (handleOption k) v else handleOption k v;
> +
> +      handleOption = k: renderOption (optionFormat k) k;
> +
> +      renderOption =
> +        {

One thing I really like about the new format is that it drops the use of `mkList`, making it much easier to introduce some sort of `lib.cli.mkUnescaped` that could be set on individual arguments and would let you reference envars and whatnot in the output.

Not really a review comment, just a side note.
