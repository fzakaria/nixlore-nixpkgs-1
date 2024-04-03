From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmenu: init at 1.2.0
Date: Wed, 03 Apr 2024 15:00:20 +0000
Message-ID: <300096.rc1549923240@nixpkgs.nixlore.dev>
In-Reply-To: <300096.rc1549874574@nixpkgs.nixlore.dev>
References: <300096@nixpkgs.nixlore.dev> <300096.rc1549874574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300096#discussion_r1549923240
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmenu/package.nix b/pkgs/by-name/rm/rmenu/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    # fix config and theme
> +    mkdir -p $out/etc/xdg/rmenu
> +    cp -vf $src/rmenu/public/config.yaml $out/etc/xdg/rmenu/config.yaml
> +    sed -i "s@~\/\.config\/rmenu\/themes@$out\/themes@g" $out/etc/xdg/rmenu/config.yaml
> +    sed -i "s@~\/\.config\/rmenu@$out\/plugins@g" $out/etc/xdg/rmenu/config.yaml
> +    ln -sf  $out/themes/dark.css $out/etc/xdg/rmenu/style.css
> +  '';
> +

Good catch, i didn't know this was a thing but makes sense for profiles and shells. Tested and works great :)
With this change, does it still make sense to use `$out/etc/xdg` which will be auto-linked into `run/current-system/sw/etc/xdg/`, or would a different (not linked) path make more sense how that the wrapper manages the XDG_CONFIG_DIRS that are set for it?
