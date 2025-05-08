From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL_compat: set rpath during installation; add tests
Date: Thu, 08 May 2025 18:41:36 +0000
Message-ID: <405305.rc2080281602@nixpkgs.nixlore.dev>
In-Reply-To: <405305.rc2080261359@nixpkgs.nixlore.dev>
References: <405305@nixpkgs.nixlore.dev> <405305.rc2080261359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405305#discussion_r2080281602
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL_compat/package.nix b/pkgs/by-name/sd/SDL_compat/package.nix
> @@ -52,8 +58,33 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  # Darwin fails with "Critical error: required built-in appearance SystemAppearance not found"
> +  doCheck = !stdenv.hostPlatform.isDarwin;
> +  checkPhase = ''
> +    runHook preCheck
> +    ./testver
> +    runHook postCheck
> +  '';

`versionCheckHook` runs the installed executable of the package with `--version` argument, the `testver` is just one of many example programs that are built alongside the lib and never installed. Most of them are displaying something on the screen or are benchmarking so they're not very useful for us.
