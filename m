From: "TotalTaxAmount" <TotalTaxAmount@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] high-tide: init at 0.1.0
Date: Sat, 18 Jan 2025 23:08:51 +0000
Message-ID: <370085.rc1921270348@nixpkgs.nixlore.dev>
In-Reply-To: <370085.rc1921263433@nixpkgs.nixlore.dev>
References: <370085@nixpkgs.nixlore.dev> <370085.rc1921263433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370085#discussion_r1921270348
X-GitHub-Login: TotalTaxAmount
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

XDG_CACHE_HOME wasn't set for me on Hyprland, I could move it to .cache though I wasn't sure if $HOME/.cache is the correct "nix" way to do that or if there is a nix way to get the user home dir
