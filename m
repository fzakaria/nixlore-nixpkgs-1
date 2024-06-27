From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix impure configure phase
Date: Thu, 27 Jun 2024 20:56:04 +0000
Message-ID: <322799.rc1657809297@nixpkgs.nixlore.dev>
In-Reply-To: <322799.patch.f2f7ea87e8e9@nixpkgs.nixlore.dev>
References: <322799@nixpkgs.nixlore.dev> <322799.patch.f2f7ea87e8e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322799#discussion_r1657809297
X-GitHub-Login: hsjobeki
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

I'm not a bash expert, but whats that `''` about ?
```suggestion
        ${python.executable} configure.py --prefix="$prefix" "${configureFlags[@]}"
```

Shouldn't it work without these empty quotes ?
