From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inter: 3.19 -> 4.0
Date: Mon, 20 Nov 2023 10:07:08 +0000
Message-ID: <268638.rc1398949470@nixpkgs.nixlore.dev>
In-Reply-To: <268638.patch.c6a430429776@nixpkgs.nixlore.dev>
References: <268638@nixpkgs.nixlore.dev> <268638.patch.c6a430429776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268638#discussion_r1398949470
X-GitHub-Login: jtrees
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

I see that you've switched to the variable font now. Should we include the non-variable otfs as a fallback too? I don't know much about the font stack but perhaps not all applications support the variable fonts?
