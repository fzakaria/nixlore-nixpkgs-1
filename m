From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.invidious: unstable-2022-11-28 -> 0.2.6
Date: Mon, 23 Oct 2023 23:05:45 +0000
Message-ID: <262561.rc1369358781@nixpkgs.nixlore.dev>
In-Reply-To: <262561.rc1369334202@nixpkgs.nixlore.dev>
References: <262561@nixpkgs.nixlore.dev> <262561.rc1369334202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262561#discussion_r1369358781
X-GitHub-Login: mguentner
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

When `fetchzip` is used the `Makefile` is gone from `src` :)
