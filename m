From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Tue, 21 Oct 2025 08:29:41 +0000
Message-ID: <404233.rc2447234874@nixpkgs.nixlore.dev>
In-Reply-To: <404233.rc2447083423@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.rc2447083423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2447234874
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -111,38 +114,219 @@ rec {
> [...]
> +
> +    : Options, see below.
> +
> +    `attrs`
> +
> +    : The attributes to transform into arguments.
> +
> +    # Options

> ```suggestion
>     ## Options
> ```
>
> Treat this as child of inputs?

The flat structure is what is currently used in the complementary `toGNUCommandLine` function:

https://github.com/NixOS/nixpkgs/blob/9aabd6e4912742537f1d7cb3a8d327bd12a3d1e4/lib/cli.nix#L43-L113

If we nest the possible `options` values, would it not be better to do this inside:

https://github.com/NixOS/nixpkgs/blob/9aabd6e4912742537f1d7cb3a8d327bd12a3d1e4/lib/cli.nix#L48-L52

This might be out of the scope of this PR, although this could be done in a separate commit.
