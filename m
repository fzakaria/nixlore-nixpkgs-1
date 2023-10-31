From: "adrlau" <adrlau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zpix-pixel-font: init at 3.1.8
Date: Tue, 31 Oct 2023 22:32:07 +0000
Message-ID: <264255.rc1378223158@nixpkgs.nixlore.dev>
In-Reply-To: <264255.rc1377683290@nixpkgs.nixlore.dev>
References: <264255@nixpkgs.nixlore.dev> <264255.rc1377683290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264255#discussion_r1378223158
X-GitHub-Login: adrlau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zp/zpix-pixel-font/package.nix b/pkgs/by-name/zp/zpix-pixel-font/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm444 $srcs/*.bdf $out/share/fonts/misc/zpix.bdf
> +    install -Dm444 $srcs/*.ttf $out/share/fonts/truetype/zpix.ttf

I ended up pinning it to ```$srcs/*zpix-pixel-font.bdf```` (and same for .ttf ) .    *.ttf for example seemed to be pretty standard when it comes to fonts in the nixpackages.
