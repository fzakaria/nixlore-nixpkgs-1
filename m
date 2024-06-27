From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Thu, 27 Jun 2024 07:56:29 +0000
Message-ID: <277531.rc1656649057@nixpkgs.nixlore.dev>
In-Reply-To: <277531.rc1656542562@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.rc1656542562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1656649057
X-GitHub-Login: hakan-demirli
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

Rather than using the main repo and adding 4+ patches I think it would be more suitable to use [an active fork of the repo](https://github.com/boydaihungst/xdg-desktop-portal-termfilechooser). Owner of the fork is not a nix user but I have been using his fork for the last couple of months. I also don't mind maintaining a nix specific fork myself if his fork is not suitable for some reason.
