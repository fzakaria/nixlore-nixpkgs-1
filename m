From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: fix evaluation failure when `fonts.packages` contains path
Date: Tue, 28 May 2024 00:45:11 +0000
Message-ID: <315149.rc1616457174@nixpkgs.nixlore.dev>
In-Reply-To: <315149.rc1616297246@nixpkgs.nixlore.dev>
References: <315149@nixpkgs.nixlore.dev> <315149.rc1616297246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315149#discussion_r1616457174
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

BTW, just note that your original implementation also has this disadvantage.
