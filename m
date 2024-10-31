From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] telegram-desktop: port derivation improvements from kotatogram-desktop
Date: Thu, 31 Oct 2024 21:35:14 +0000
Message-ID: <352359.rc1825187653@nixpkgs.nixlore.dev>
In-Reply-To: <352359.patch.44e8a1e25af2@nixpkgs.nixlore.dev>
References: <352359@nixpkgs.nixlore.dev> <352359.patch.44e8a1e25af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352359#discussion_r1825187653
X-GitHub-Login: NickCao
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

Strange, telegram-desktop doesn't seem to depend on these paths on current master.
