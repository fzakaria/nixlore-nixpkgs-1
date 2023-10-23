From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.invidious: unstable-2022-11-28 -> 0.2.6
Date: Mon, 23 Oct 2023 22:43:58 +0000
Message-ID: <262561.rc1369334202@nixpkgs.nixlore.dev>
In-Reply-To: <262561.patch.05ae3057a6e6@nixpkgs.nixlore.dev>
References: <262561@nixpkgs.nixlore.dev> <262561.patch.05ae3057a6e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262561#discussion_r1369334202
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/invidious/default.nix b/pkgs/applications/video/kodi/addons/invidious/default.nix
> @@ -21,12 +18,16 @@ buildKodiAddon rec {
>      inputstreamhelper
>    ];
>  
> +  prePatch = ''
> +    substituteInPlace Makefile --replace 'zip -r' '${zip}/bin/zip -r'

i looked at the Makefile and it takes source to create a zip file... but we don't use the zip file

i don't think we need the Makefile in this case, do we?
