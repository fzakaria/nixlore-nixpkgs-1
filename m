From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] telegram-desktop: port derivation improvements from kotatogram-desktop
Date: Thu, 31 Oct 2024 22:04:19 +0000
Message-ID: <352359.rc1825226913@nixpkgs.nixlore.dev>
In-Reply-To: <352359.rc1825187653@nixpkgs.nixlore.dev>
References: <352359@nixpkgs.nixlore.dev> <352359.rc1825187653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352359#discussion_r1825226913
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
> @@ -198,6 +200,14 @@ stdenv.mkDerivation (finalAttrs: {
>      ln -s $out/{Applications/${finalAttrs.meta.mainProgram}.app/Contents/MacOS,bin}
>    '';
>  
> +  preFixup = ''
> +    remove-references-to \
> +      -t ${stdenv.cc.cc} \
> +      -t ${microsoft-gsl} \
> +      -t ${tg_owt.dev} \

Indeed, looks like stdenv.cc.cc and tg_owt.dev have fixed on its own through time. microsoft-gsl is likely just because it's now always bundled due to not having a release for a long time. But it seems it had a release a week ago so likely to start to use the system one soon again... So it seems no need right now but may be needed in future for microsoft-gsl.
