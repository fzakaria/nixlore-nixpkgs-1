From: "ryanccn" <ryanccn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cascadia-code: add useVariableFont option
Date: Thu, 20 Mar 2025 08:47:34 +0000
Message-ID: <391207.rc2005077092@nixpkgs.nixlore.dev>
In-Reply-To: <391207.patch.b96ad59034e8@nixpkgs.nixlore.dev>
References: <391207@nixpkgs.nixlore.dev> <391207.patch.b96ad59034e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391207#discussion_r2005077092
X-GitHub-Login: ryanccn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cascadia-code/package.nix b/pkgs/by-name/ca/cascadia-code/package.nix
> @@ -2,23 +2,28 @@
> [...]
>  
> -    install -Dm644 otf/static/*.otf -t $out/share/fonts/opentype
> -    install -Dm644 ttf/static/*.ttf -t $out/share/fonts/truetype
> +    ${
> +      if useVariableFont then
> +        "install -Dm644 ttf/*.ttf -t $out/share/fonts/truetype"
> +      else
> +        "install -Dm644 otf/static/*.otf -t $out/share/fonts/opentype && install -Dm644 ttf/static/*.ttf -t $out/share/fonts/truetype"

Please put the two `install` commands on separate lines; sorry! I was under the assumption that they were installing to the same destination, which is evidently not the case.
