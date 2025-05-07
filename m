From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdl2-compat: minor improvements
Date: Wed, 07 May 2025 18:00:04 +0000
Message-ID: <404501.rc2078195072@nixpkgs.nixlore.dev>
In-Reply-To: <404501.patch.6753ce53f161@nixpkgs.nixlore.dev>
References: <404501@nixpkgs.nixlore.dev> <404501.patch.6753ce53f161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404501#discussion_r2078195072
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl2-compat/package.nix b/pkgs/by-name/sd/sdl2-compat/package.nix
> @@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
>    # skip timing-based tests as those are flaky
>    env.SDL_TESTS_QUICK = 1;
>  
> -  doCheck = testSupport && stdenv.buildPlatform.canExecute stdenv.hostPlatform;
> +  doCheck = testSupport;

why can't this be `true` unconditionally?
