From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switcheroo: add missing imagemagick dependency
Date: Fri, 02 Aug 2024 07:54:44 +0000
Message-ID: <331334.rc1701452053@nixpkgs.nixlore.dev>
In-Reply-To: <331334.rc1701164344@nixpkgs.nixlore.dev>
References: <331334@nixpkgs.nixlore.dev> <331334.rc1701164344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331334#discussion_r1701452053
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switcheroo/package.nix b/pkgs/by-name/sw/switcheroo/package.nix
> @@ -48,11 +49,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      libadwaita
>    ] ++ lib.optionals stdenv.isDarwin [
>      darwin.apple_sdk.frameworks.Foundation
>    ];
>  
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix PATH : "${imagemagick}/bin"

Thanks, I did not know about that function :smile:
