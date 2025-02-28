From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-network-manager: init at 2024-09-03
Date: Fri, 28 Feb 2025 18:22:55 +0000
Message-ID: <379331.rc1975849003@nixpkgs.nixlore.dev>
In-Reply-To: <379331.patch.3e929a828365@nixpkgs.nixlore.dev>
References: <379331@nixpkgs.nixlore.dev> <379331.patch.3e929a828365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379331#discussion_r1975849003
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-network-manager/package.nix b/pkgs/by-name/ro/rofi-network-manager/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +      networkmanager
> +    ]
> +    ++ lib.optionals (backend == "x11") [
> +      rofi
> +    ]
> +    ++ lib.optionals (backend == "wayland") [
> +      rofi-wayland
> +    ]

It would probably be a better idea to just use the rofi from PATH, wouldn't it? Then we don't need an override for wayland users and the package is always cached.
