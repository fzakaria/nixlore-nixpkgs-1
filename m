From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Tue, 21 Oct 2025 17:39:19 +0000
Message-ID: <404233.rc2449173395@nixpkgs.nixlore.dev>
In-Reply-To: <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2449173395
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -111,38 +116,224 @@ rec {
> [...]
> -      render =
> +      optionFormat = optionName: {
> +        option = if isLong optionName then "--${optionName}" else "-${optionName}";
> +        sep = if isLong optionName then "=" else "";
> +        inherit explicitBool formatArg;
> +      };
> +    in
> +    lib.cli.toCommandLine optionFormat;

Although personal preference, it might be more elegant to inline the local single-use `optionFormat` variable. Feel free to ignore this subjective request.
