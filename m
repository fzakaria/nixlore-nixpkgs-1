From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Fri, 23 Feb 2024 07:07:54 +0000
Message-ID: <282377.rc1500273369@nixpkgs.nixlore.dev>
In-Reply-To: <282377.patch.5bf2637b4890@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev> <282377.patch.5bf2637b4890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#discussion_r1500273369
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -200,6 +224,15 @@ in {
> [...]
>        };
> +
> +      configPackages = lib.mkOption {
> +        type = lib.types.listOf lib.types.package;
> +        default = [];
> +        description = lib.mdDoc ''
> +          List of packages that provide pipewire configuration, in the form of
> +          `share/pipewire/*/*.properties` files.

Nit: it's not actually `.properties` I think? Unless Pipewire also accepts that? But it's usually .conf or .json
