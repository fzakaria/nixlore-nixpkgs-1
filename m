From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bristol: fix build with gcc 14, modernize
Date: Mon, 10 Mar 2025 10:06:19 +0000
Message-ID: <388486.rc1986977471@nixpkgs.nixlore.dev>
In-Reply-To: <388486.rc1986868926@nixpkgs.nixlore.dev>
References: <388486@nixpkgs.nixlore.dev> <388486.rc1986868926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388486#discussion_r1986977471
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bristol/package.nix b/pkgs/by-name/br/bristol/package.nix
> @@ -17,31 +19,38 @@ stdenv.mkDerivation rec {
> [...]
> +    libX11
> +    libXext
> +    xorgproto
>    ];
>  
> -  patchPhase = "sed -i '41,43d' libbristolaudio/audioEngineJack.c"; # disable alsa/iatomic
> +  postPatch = ''
> +    sed -i '41,43d' libbristolaudio/audioEngineJack.c  # disable alsa/iatomic

sorry, I know what it means and does, It seems to be more fragile way to patch than `substiuteInPlace`.  What acceptance precedence does it have in nixpkgs ?
