From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asusctl: 6.0.12 -> 6.1.0
Date: Wed, 05 Feb 2025 06:48:41 +0000
Message-ID: <379418.rc1942328709@nixpkgs.nixlore.dev>
In-Reply-To: <379418.patch.26227e015239@nixpkgs.nixlore.dev>
References: <379418@nixpkgs.nixlore.dev> <379418.patch.26227e015239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379418#discussion_r1942328709
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asusctl/package.nix b/pkgs/by-name/as/asusctl/package.nix
> @@ -13,54 +13,55 @@
> [...]
> +      --replace-fail /usr/bin/asusd-user $out/bin/asusd-user \
> +      --replace-fail /usr/bin/sleep ${lib.getExe' coreutils "sleep"}
>  
>      substituteInPlace Makefile \
> -      --replace /usr/bin/grep ${lib.getExe gnugrep}
> +      --replace-fail /usr/bin/grep ${lib.getExe gnugrep}
> +
> +    substituteInPlace /build/asusctl-${version}-vendor/sg-0.4.0/build.rs \

Oof. Very very oof. Not sure what we can do though.
