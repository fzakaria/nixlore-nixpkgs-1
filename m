From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _86Box: bring roms together
Date: Tue, 26 Mar 2024 11:50:09 +0000
Message-ID: <288072.rc1539072762@nixpkgs.nixlore.dev>
In-Reply-To: <288072.rc1537466741@nixpkgs.nixlore.dev>
References: <288072@nixpkgs.nixlore.dev> <288072.rc1537466741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288072#discussion_r1539072762
X-GitHub-Login: lucasew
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

Done
