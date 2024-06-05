From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxc: added option for unprivileged containers
Date: Wed, 05 Jun 2024 18:15:09 +0000
Message-ID: <310088.rc1628215565@nixpkgs.nixlore.dev>
In-Reply-To: <310088.patch.389de87aed7f@nixpkgs.nixlore.dev>
References: <310088@nixpkgs.nixlore.dev> <310088.patch.389de87aed7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310088#discussion_r1628215565
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxc.nix b/nixos/modules/virtualisation/lxc.nix
> @@ -73,5 +93,26 @@ in
> [...]
> +        group = "root";
> +        program = "lxc-user-nic";
> +      };
> +    };
> +
> +    # Add lxc-net service if unpriv mode is enabled.
> +    systemd.packages = lib.mkIf cfg.unpriv [ pkgs.lxc ];
> +    systemd.services = lib.mkIf cfg.unpriv {

This creates a service with no Exec. Is that on purpose?
