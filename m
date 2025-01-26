From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fortune: fix cross build
Date: Sun, 26 Jan 2025 15:29:41 +0000
Message-ID: <376323.rc1929800546@nixpkgs.nixlore.dev>
In-Reply-To: <376323.rc1929800072@nixpkgs.nixlore.dev>
References: <376323@nixpkgs.nixlore.dev> <376323.rc1929800072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376323#discussion_r1929800546
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fortune/package.nix b/pkgs/by-name/fo/fortune/package.nix
> @@ -20,11 +21,16 @@ stdenv.mkDerivation rec {
> [...]
> +    [
> +      cmake
> +      perl
> +      rinutils
> +    ]
> +    ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
> +      # "strfile" must be in PATH for cross-compiling builds.
> +      fortune

It is needed because the `fortune` build compiles and uses a custom `strfile` tool. So we need to get this tool from the native `fortune` package to cross-compile. (The cross build will contain `strfile` for the host platform only.)

I don't think it would make sense to use `finalAttrs` (`finalPackage`) here but I am not sure. Probably you would run into infinite recursion.
