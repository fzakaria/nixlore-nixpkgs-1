From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix impure configure phase
Date: Fri, 28 Jun 2024 00:58:54 +0000
Message-ID: <322799.rc1657972902@nixpkgs.nixlore.dev>
In-Reply-To: <322799.rc1657809297@nixpkgs.nixlore.dev>
References: <322799@nixpkgs.nixlore.dev> <322799.rc1657809297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322799#discussion_r1657972902
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -102,9 +102,14 @@ let
> [...]
> -    configurePlatforms = [];
> +    configurePlatforms = [ ];
>  
> -    dontDisableStatic = true;
> +    configurePhase = ''
> +      runHook preConfigure
> +      CC_host="$CC_FOR_BUILD" CXX_host="$CXX_FOR_BUILD" \
> +        ${python.executable} configure.py --prefix="$prefix" "''${configureFlags[@]}"

~~Hm, I wanted to post a link to the documentation but it looks like it’s not currently documented though IIRC it was before… https://nix.dev/manual/nix/2.18/language/string-interpolation
Anyway, https://releases.nixos.org/nix-dev/2015-December/019018.html~~

Documentation: https://nix.dev/manual/nix/2.18/language/values#primitives:~:text=Since%20%24%7B%20and%20%27%27,escapes%20any%20other%20character%2E
