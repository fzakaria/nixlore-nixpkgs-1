From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] menulibre: init at 2.2.3
Date: Sat, 02 Dec 2023 01:47:48 +0000
Message-ID: <264513.rc1412698629@nixpkgs.nixlore.dev>
In-Reply-To: <264513.rc1412638535@nixpkgs.nixlore.dev>
References: <264513@nixpkgs.nixlore.dev> <264513.rc1412638535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264513#discussion_r1412698629
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/menulibre/package.nix b/pkgs/by-name/me/menulibre/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    gtk3
> +    intltool
> +    gobject-introspection
> +    wrapGAppsHook
> +  ];
> +
> +  postPatch = ''
> +    sed -i "/__menulibre_data_directory__/s@(data_dir)@'$out/share/menulibre'@" setup.py

Yes, do you think it needs a comment explaining what it does? or maybe that this needs to use `patches`? I did not want to use `patches` because it makes it more tedious to update.
