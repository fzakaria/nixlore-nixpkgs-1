From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shiori: embed version in executable
Date: Tue, 26 Nov 2024 13:03:23 +0000
Message-ID: <359146.rc1858502817@nixpkgs.nixlore.dev>
In-Reply-To: <359146.patch.d4f3facaae0b@nixpkgs.nixlore.dev>
References: <359146@nixpkgs.nixlore.dev> <359146.patch.d4f3facaae0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359146#discussion_r1858502817
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shiori/package.nix b/pkgs/by-name/sh/shiori/package.nix
> @@ -15,6 +15,12 @@ buildGoModule rec {
>      sha256 = "sha256-gMIpDiA5ncZ50WZ2Y57mScTEXzeObgZxP+nkWe+a8Eo=";
>    };
>  
> +  prePatch = ''
> +    substituteInPlace main.go \
> +      --replace-fail 'version = "dev"' 'version = "${version}"' \
> +      --replace-fail 'commit  = "none"' 'commit  = "tag v${version}"'
> +  '';

You can set these with ldflags: https://github.com/go-shiori/shiori/blob/660d425288e5d47b0f0cdcd03c6fa77cece11f6b/Makefile#L14
