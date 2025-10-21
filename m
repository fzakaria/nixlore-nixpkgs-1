From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Tue, 21 Oct 2025 18:57:07 +0000
Message-ID: <404233.rc2449397233@nixpkgs.nixlore.dev>
In-Reply-To: <404233.rc2449170087@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.rc2449170087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2449397233
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -111,38 +116,224 @@ rec {
> [...]
> +      explicitBool ? false,
> +      formatArg ? lib.generators.mkValueStringDefault { },
>      }:
> -    options:
>      let
> -      render =
> +      optionFormat = optionName: {
> +        option = if isLong optionName then "--${optionName}" else "-${optionName}";

I think the usage of `optionalString` along with string concat makes this code more complicated than it needs to be.
