From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init at 1.3.0
Date: Sun, 05 Nov 2023 14:10:48 +0000
Message-ID: <261103.rc1382583785@nixpkgs.nixlore.dev>
In-Reply-To: <261103.rc1382574704@nixpkgs.nixlore.dev>
References: <261103@nixpkgs.nixlore.dev> <261103.rc1382574704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261103#discussion_r1382583785
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunarvim/package.nix b/pkgs/by-name/lu/lunarvim/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +    for iconDir in utils/desktop/*/; do
> +      install -Dm444 $iconDir/lvim.svg -t $out/share/icons/hicolor/$(basename $iconDir)/apps
> +    done
> +
> +    install -Dm444 utils/desktop/lvim.desktop -t $out/share/applications
> +
> +    wrapProgram $out/bin/lvim --prefix PATH : ${ lib.makeBinPath finalAttrs.buildInputs }
> +  '' + lib.optionalString nvimAlias ''

I'll take your word for it.
