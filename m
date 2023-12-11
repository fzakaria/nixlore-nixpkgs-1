From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {gnome-,}resources: merge, fix up
Date: Mon, 11 Dec 2023 06:38:16 +0000
Message-ID: <273374.rc1421993701@nixpkgs.nixlore.dev>
In-Reply-To: <273374.rc1421800013@nixpkgs.nixlore.dev>
References: <273374@nixpkgs.nixlore.dev> <273374.rc1421800013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273374#discussion_r1421993701
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resources/package.nix b/pkgs/by-name/re/resources/package.nix
> @@ -48,8 +50,19 @@ stdenv.mkDerivation (finalAttrs: {
>      glib
>      gtk4
>      libadwaita
> +    dmidecode
> +    util-linux
>    ];

Run time deps doesn't need to be in buildInputs, only build time deps need to be here. We make sure the runtime deps are available via the patches.
