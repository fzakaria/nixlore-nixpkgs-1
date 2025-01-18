From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] high-tide: init at 0.1.0
Date: Sat, 18 Jan 2025 22:47:30 +0000
Message-ID: <370085.rc1921263433@nixpkgs.nixlore.dev>
In-Reply-To: <370085.patch.7418ef813357@nixpkgs.nixlore.dev>
References: <370085@nixpkgs.nixlore.dev> <370085.patch.7418ef813357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370085#discussion_r1921263433
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/high-tide/package.nix b/pkgs/by-name/hi/high-tide/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    pkg-config
> +    libadwaita
> +  ];
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      # XDG_CACHE_HOME needs to be set, or high-tide will save images to its working dir.
> +      --prefix XDG_CACHE_HOME : "/tmp"

Everything else seems okay but...

Should we be overriding this? (i assume most DEs would set it automatically?)

But even then, as per XDG specs XDG_CACHE should *probably* point to a directory in `~/.cache` and not `/tmp`?
