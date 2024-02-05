From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] menulibre: init at 2.2.3
Date: Mon, 05 Feb 2024 19:09:18 +0000
Message-ID: <264513.rc1478763421@nixpkgs.nixlore.dev>
In-Reply-To: <264513.patch.0fb4434d0e90@nixpkgs.nixlore.dev>
References: <264513@nixpkgs.nixlore.dev> <264513.patch.0fb4434d0e90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264513#discussion_r1478763421
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/menulibre/package.nix b/pkgs/by-name/me/menulibre/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    intltool
> +    gobject-introspection
> +    wrapGAppsHook
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace 'data_dir =' "data_dir = '$out/share/menulibre' #" \

optional: `--replace-fail` is a new recommended flag and `--replace` will be eventually deprecated
