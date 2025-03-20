From: "DynamicGoose" <DynamicGoose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cascadia-code: add useVariableFont option
Date: Thu, 20 Mar 2025 15:01:56 +0000
Message-ID: <391207.rc2005849714@nixpkgs.nixlore.dev>
In-Reply-To: <391207.rc2005077092@nixpkgs.nixlore.dev>
References: <391207@nixpkgs.nixlore.dev> <391207.rc2005077092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391207#discussion_r2005849714
X-GitHub-Login: DynamicGoose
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

oh man, I forgot to build and now there's a syntax error. I'm really sorry! Will fix!
