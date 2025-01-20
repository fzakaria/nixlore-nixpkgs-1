From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] eb-garamond: add TTF and WOFF
Date: Mon, 20 Jan 2025 13:14:34 +0000
Message-ID: <375307.rc1922387643@nixpkgs.nixlore.dev>
In-Reply-To: <375307.patch.e031d66483bb@nixpkgs.nixlore.dev>
References: <375307@nixpkgs.nixlore.dev> <375307.patch.e031d66483bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375307#discussion_r1922387643
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eb/eb-garamond/package.nix b/pkgs/by-name/eb/eb-garamond/package.nix
> @@ -1,23 +1,40 @@
> [...]
>    installPhase = ''
>      runHook preInstall
>  
> -    install -Dm644 otf/*.otf                                 -t $out/share/fonts/opentype
> -    install -Dm644 Changes README.markdown README.xelualatex -t $out/share/doc/${pname}-${version}
> +    install -Dm644 build/*.ttf  -t $out/share/fonts/truetype/EBGaramond
> +    install -Dm644 build/*.otf  -t $out/share/fonts/opentype/EBGaramond
> +    install -Dm644 web/*.woff   -t $out/share/fonts/woff/EBGaramond

I think these should be without the additional `/EBGaramond` directory (cf. other font packages such as [dejavu](https://github.com/NixOS/nixpkgs/blob/107d5ef05c0b1119749e381451389eded30fb0d5/pkgs/data/fonts/iosevka/default.nix#L126-L128), [iosevka](https://github.com/NixOS/nixpkgs/blob/5df43628fdf08d642be8ba5b3625a6c70731c19c/pkgs/by-name/io/iosevka/package.nix#L129-L131), [garamond-libre](https://github.com/NixOS/nixpkgs/blob/5df43628fdf08d642be8ba5b3625a6c70731c19c/pkgs/by-name/ga/garamond-libre/package.nix#L20))
