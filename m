From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sane-backends: 1.2.1 -> 1.3.1
Date: Wed, 24 Jul 2024 19:28:14 +0000
Message-ID: <328459.rc1690322885@nixpkgs.nixlore.dev>
In-Reply-To: <328459.patch.4edef1362fc2@nixpkgs.nixlore.dev>
References: <328459@nixpkgs.nixlore.dev> <328459.patch.4edef1362fc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328459#discussion_r1690322885
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/backends/default.nix b/pkgs/applications/graphics/sane/backends/default.nix
> @@ -1,57 +1,89 @@
> [...]
> -      url = "https://raw.githubusercontent.com/void-linux/void-packages/4b97cd2fb4ec38712544438c2491b6d7d5ab334a/srcpkgs/sane/patches/sane-desc-cross.patch";
> -      sha256 = "sha256-y6BOXnOJBSTqvRp6LwAucqaqv+OLLyhCS/tXfLpnAPI=";
> -    })
> -  ];
> -
>    postPatch = ''
> +    # Do not create lock dir in install phase
> +    sed -i '/^install-lockpath:/!b;n;c\       # pass' backend/Makefile.am

Thank you for this improvement!

Could you explain shortly what exactly the `!b;n;c\` does?

Also, will this fail silently if upstream changes, and if yes is there a way to make it fail loudly, like e.g. https://nixos.org/manual/nixpkgs/stable/#fun-substitute-replace-fail ?

Thanks!
