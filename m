From: "Guekka" <Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Thu, 15 Aug 2024 11:50:13 +0000
Message-ID: <277531.rc1718301325@nixpkgs.nixlore.dev>
In-Reply-To: <277531.rc1656542562@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.rc1656542562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1718301325
X-GitHub-Login: Guekka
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

I've started working on an alternative, [termfilepickers](https://github.com/Guekka/xdg-desktop-portal-termfilepickers), written in Rust

It's still very WIP but seems to work (wrappers not included yet)
