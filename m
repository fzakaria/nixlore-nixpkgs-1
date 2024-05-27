From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: fix evaluation failure when `fonts.packages` contains path
Date: Mon, 27 May 2024 18:26:32 +0000
Message-ID: <315149.rc1616315129@nixpkgs.nixlore.dev>
In-Reply-To: <315149.rc1616297246@nixpkgs.nixlore.dev>
References: <315149@nixpkgs.nixlore.dev> <315149.rc1616297246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315149#discussion_r1616315129
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -191,7 +191,10 @@ in {
>        };
>      };
>  
> -    programs.steam.extraPackages = cfg.fontPackages;
> +    programs.steam.extraPackages = [ (pkgs.runCommand "X11-fonts" { preferLocalBuild = true; } ''
> +      mkdir -p "$out/share"
> +      ln -s "${pkgs.symlinkJoin { name = "steam-fonts"; paths = cfg.fontPackages; }}/share/fonts" "$out/share/fonts"
> +    '')];

The disadvantage of this proposal is that if an element of `extraPackages` or `fontPackages` is not a `package` (derivation) it will be linked to a wrong place so it won't be available in the steam environment.
