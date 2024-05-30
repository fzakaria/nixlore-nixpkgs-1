From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome-keyring: rewrite module and fix unlocking on GDM session login
Date: Thu, 30 May 2024 15:28:58 +0000
Message-ID: <315874.rc1620957659@nixpkgs.nixlore.dev>
In-Reply-To: <315874.rc1620946319@nixpkgs.nixlore.dev>
References: <315874@nixpkgs.nixlore.dev> <315874.rc1620946319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315874#discussion_r1620957659
X-GitHub-Login: JohnRTitor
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

Overlays are pretty complicated for new users. I added the option in case anyone wants to override the gnome-keyring package like use an older version, or patch it themselves.

This package option helps sort that out without resorting to overlays, which can actually rebuild the whole system sometimes (may be not for this package). Overlays are known to cause problems.

As for the `gcrPackage` option, I thought I would use `gcr_4` with this. I assume `gcr` ver 3 is still the default due to compatibility issues but for GNOME 46, shouldn't `gcr_4` be the default?
