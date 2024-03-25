From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _86Box: bring roms together
Date: Mon, 25 Mar 2024 11:53:05 +0000
Message-ID: <288072.rc1537466741@nixpkgs.nixlore.dev>
In-Reply-To: <288072.patch.f27f53853313@nixpkgs.nixlore.dev>
References: <288072@nixpkgs.nixlore.dev> <288072.patch.f27f53853313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288072#discussion_r1537466741
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
> @@ -48,38 +49,46 @@ stdenv.mkDerivation rec {
> [...]
> -    license = with licenses; [ gpl2Only ] ++ optional unfreeEnableDiscord unfree;
> +    license = with licenses; [ gpl2Only ]
> +      ++ optional (unfreeEnableDiscord || unfreeEnableRoms) unfree;
>      maintainers = [ maintainers.jchw ];
>      platforms = platforms.linux;
>    };
> -}
> +})

Sorry for being so strict, but this should be part of the `finalAttrs` commit. Also, the commit message of that is a bit long. Can become more concise.
