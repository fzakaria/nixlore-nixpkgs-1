From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Sat, 17 Aug 2024 11:14:58 +0000
Message-ID: <277531.rc1720760120@nixpkgs.nixlore.dev>
In-Reply-To: <277531.rc1656542562@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.rc1656542562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1720760120
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    })
> +  ];
> +
> +  postPatch = ''
> +    # Allow using ranger out of the box without any configuration.
> +    substituteInPlace src/core/config.c \
> +      --replace-fail '"/usr/share/xdg-desktop-portal-termfilechooser/ranger-wrapper.sh"' '"${placeholder "out"}/share/xdg-desktop-portal-termfilechooser/ranger-wrapper.sh"'
> +

I've had a (superficial) look at it and I think that this would be better suited for inclusion in nixpkgs. I could change this pr to adapt it to your portal or close it and let you open a new one, depending on your motivation.
