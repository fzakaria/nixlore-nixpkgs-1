From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxclocker: init at 1.4.0
Date: Wed, 13 Dec 2023 20:49:03 +0000
Message-ID: <273219.rc1425869476@nixpkgs.nixlore.dev>
In-Reply-To: <273219.patch.60cb6ee94f9a@nixpkgs.nixlore.dev>
References: <273219@nixpkgs.nixlore.dev> <273219.patch.60cb6ee94f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273219#discussion_r1425869476
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tuxclocker.nix b/nixos/modules/services/misc/tuxclocker.nix
> @@ -0,0 +1,72 @@
> [...]
> +    {
> +      environment.systemPackages = [
> +        (if cfg.useUnfree then pkgs.tuxclocker else pkgs.tuxclocker-without-unfree)
> +      ];
> +
> +      services.dbus.packages = [
> +        (if cfg.useUnfree then pkgs.tuxclocker else pkgs.tuxclocker-without-unfree)
> +      ];

We should put the package into a let in to not duplicate the condition
