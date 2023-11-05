From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init at 1.3.0
Date: Sun, 05 Nov 2023 13:18:58 +0000
Message-ID: <261103.rc1382574704@nixpkgs.nixlore.dev>
In-Reply-To: <261103.patch.1d6f7bfae983@nixpkgs.nixlore.dev>
References: <261103@nixpkgs.nixlore.dev> <261103.patch.1d6f7bfae983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261103#discussion_r1382574704
X-GitHub-Login: teto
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

I think it's best to refer to `finalAttrs.nvimAlias` so users can override this with overrideAttrs and not override.
