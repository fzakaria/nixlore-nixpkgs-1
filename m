From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bcachefs: update comments, release-notes, only use IFS for bcachefs, update bcachefs-tools and module
Date: Mon, 15 Jan 2024 00:21:09 +0000
Message-ID: <279852.rc1451833945@nixpkgs.nixlore.dev>
In-Reply-To: <279852.rc1451732856@nixpkgs.nixlore.dev>
References: <279852@nixpkgs.nixlore.dev> <279852.rc1451732856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279852#discussion_r1451833945
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
> @@ -19,21 +20,38 @@
> [...]
> +    })
> +  ];
> +
> +  # FIXME: Is this a bug or a nix-ism?
> +  # Tries to install to the 'systemd-minimal' and 'udev' nix installation paths
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace "\$(shell \$(PKG_CONFIG) --variable=systemdsystemunitdir systemd)" "$out/lib/systemd/system" \

Thanks for pointing this out!
