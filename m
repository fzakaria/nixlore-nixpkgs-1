From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bristol: fix build with gcc 14, modernize
Date: Mon, 10 Mar 2025 10:13:18 +0000
Message-ID: <388486.rc1986988909@nixpkgs.nixlore.dev>
In-Reply-To: <388486.rc1986868926@nixpkgs.nixlore.dev>
References: <388486@nixpkgs.nixlore.dev> <388486.rc1986868926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388486#discussion_r1986988909
X-GitHub-Login: Sigmanificient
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

I agree that sed might be more fragile

the `sed -i '41,43d' libbristolaudio/audioEngineJack.c` was alrady present prior to this pr, so I don't think it should be an big issue (I added `sed -i '35i void doPitchWheel(Baudio *baudio);' bristol/bristolmemorymoog.c` below)

However, adding a patch for every package that have been affected by gcc 14 seems a bit heavy
