From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] menulibre: init at 2.2.3
Date: Sat, 02 Dec 2023 03:48:45 +0000
Message-ID: <264513.rc1412715842@nixpkgs.nixlore.dev>
In-Reply-To: <264513.rc1412638535@nixpkgs.nixlore.dev>
References: <264513@nixpkgs.nixlore.dev> <264513.rc1412638535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264513#discussion_r1412715842
X-GitHub-Login: AndersonTorres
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

Usually sed commands require one space separating the address and the command.
And here you did not put the space.

Maybe some GNUism...
