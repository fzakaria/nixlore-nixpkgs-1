From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos-generate-config: add --flake option
Date: Wed, 12 Feb 2025 04:46:24 +0000
Message-ID: <379750.rc1951970397@nixpkgs.nixlore.dev>
In-Reply-To: <379750.rc1944644734@nixpkgs.nixlore.dev>
References: <379750@nixpkgs.nixlore.dev> <379750.rc1944644734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379750#discussion_r1951970397
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -55,6 +55,25 @@ let
> [...]
> +        # NOTE: Replace "nixos-${config.system.nixos.release}" on new releases
> +        # to update to a new stable release. You can also set this to
> +        # "nixos-unstable" for rolling-release style of updating.
> +        nixpkgs.url = "github:NixOS/nixpkgs/nixos-${config.system.nixos.release}";
> +      };
> +      outputs = inputs\@{ self, nixpkgs, ... }: {
> +        # NOTE: 'nixos' is the default hostname set by the installer
> +        nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {

This breakes the build. Should I revert it or is there a better fix then hardcoding the name?
