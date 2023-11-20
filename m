From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inter: 3.19 -> 4.0
Date: Mon, 20 Nov 2023 10:20:40 +0000
Message-ID: <268638.rc1398972695@nixpkgs.nixlore.dev>
In-Reply-To: <268638.rc1398949470@nixpkgs.nixlore.dev>
References: <268638@nixpkgs.nixlore.dev> <268638.rc1398949470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268638#discussion_r1398972695
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/inter/default.nix b/pkgs/data/fonts/inter/default.nix
> @@ -2,19 +2,19 @@
> [...]
>  
>    installPhase = ''
>      runHook preInstall
>  
> -    mkdir -p $out/share/fonts/opentype
> -    cp */*.otf $out/share/fonts/opentype
> +    mkdir -p $out/share/fonts/truetype
> +    cp Inter.ttc InterVariable*.ttf $out/share/fonts/truetype

Both variable and non-variable (which is packed into `Inter.ttc`) fonts are packaged in our new version. And as I have mentioned this in the PR description:

> Note that Inter Variable uses “Inter Variable” family name instead of sharing “Inter” family name, including them would not cause conflicts.

So applications using “Inter” will still use the non-variable version. Only when the name “Inter Variable” is specified, the variable font will take place.
