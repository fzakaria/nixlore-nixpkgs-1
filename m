From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] golden-cheetah-bin: 3.6 -> 3.7DEV2410, add darwin
Date: Tue, 10 Dec 2024 05:56:14 +0000
Message-ID: <363290.rc1877390338@nixpkgs.nixlore.dev>
In-Reply-To: <363290.rc1876463701@nixpkgs.nixlore.dev>
References: <363290@nixpkgs.nixlore.dev> <363290.rc1876463701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363290#discussion_r1877390338
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golden-cheetah-bin/darwin.nix b/pkgs/by-name/go/golden-cheetah-bin/darwin.nix
> @@ -0,0 +1,35 @@
> [...]
> +  dontBuild = true;
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p "$out/Applications/GoldenCheetah.app"
> +    cp -r * "$out/Applications/GoldenCheetah.app/"
> +    makeWrapper "$out/Applications/GoldenCheetah.app/Contents/MacOS/GoldenCheetah" "$out/bin/GoldenCheetah"
> +    runHook postInstall
> +  '';

Seems like this causes an
>        error: infinite recursion encountered
