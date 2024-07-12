From: "cjab" <cjab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 86Box: Add optional wayland support
Date: Fri, 12 Jul 2024 15:20:26 +0000
Message-ID: <324217.rc1676094786@nixpkgs.nixlore.dev>
In-Reply-To: <324217.rc1676063355@nixpkgs.nixlore.dev>
References: <324217@nixpkgs.nixlore.dev> <324217.rc1676063355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324217#discussion_r1676094786
X-GitHub-Login: cjab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
> @@ -43,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
>      pkg-config
>      makeWrapper
>      qt5.wrapQtAppsHook
> -  ];
> +  ] ++ lib.optional enableWayland extra-cmake-modules;

Thanks @Artturin ! I applied this and your other suggestion but I just wanted to understand a bit more about `strictDeps`. Should `strictDeps` be enabled here? It seems like maybe it should be whenever possible? If you have any information on it or even just a link to some documentation that would be greatly appreciated 😄 .
