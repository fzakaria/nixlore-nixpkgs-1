From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] the-dark-mod: init at 2.12
Date: Mon, 18 Nov 2024 18:06:09 +0000
Message-ID: <356578.rc1847039193@nixpkgs.nixlore.dev>
In-Reply-To: <356578.rc1847003757@nixpkgs.nixlore.dev>
References: <356578@nixpkgs.nixlore.dev> <356578.rc1847003757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356578#discussion_r1847039193
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/the-dark-mod/package.nix b/pkgs/by-name/th/the-dark-mod/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  runScript = writeShellApplication {
> +    name = "the-dark-mod";
> +    runtimeInputs = [ xorg.lndir ];
> +
> +    text = ''
> +      gameDir=''${XDG_DATA_HOME:-$HOME/.local/share}/darkmod
> +      mkdir -p "$gameDir"
> +      lndir -silent ${the-dark-mod-assets} "$gameDir"

Any updated files will be re-linked but old files won't be purged. I think what we have to do is remove all symlinks that belonged to the last version of assets first, like what I've done for [nzportable](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/nz/nzportable/package.nix#L38-L50)
