From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome-keyring: rewrite module and fix unlocking on GDM session login
Date: Thu, 30 May 2024 15:21:55 +0000
Message-ID: <315874.rc1620946319@nixpkgs.nixlore.dev>
In-Reply-To: <315874.patch.6bb516d45f2c@nixpkgs.nixlore.dev>
References: <315874@nixpkgs.nixlore.dev> <315874.patch.6bb516d45f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315874#discussion_r1620946319
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gnome-keyring.nix b/nixos/modules/services/desktops/gnome/gnome-keyring.nix
> @@ -1,53 +1,52 @@
> [...]
> +      description = ''
> +        Whether to enable GNOME Keyring daemon, a service designed to
> +        take care of the user's security credentials,
> +        such as user names and passwords.
> +      '';
>      };
> -
> +    package = lib.mkPackageOption pkgs "gnome-keyring" { default = pkgs.gnome.gnome-keyring; };

Is there as specific reason for adding the package option? Are users expected to change it? If it is just for debugging, maybe overlays would be sufficient?
