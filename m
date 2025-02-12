From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos-generate-config: add --flake option
Date: Wed, 12 Feb 2025 05:37:56 +0000
Message-ID: <379750.rc1952010184@nixpkgs.nixlore.dev>
In-Reply-To: <379750.r2610867131@nixpkgs.nixlore.dev>
References: <379750@nixpkgs.nixlore.dev> <379750.r2610867131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379750#discussion_r1952010184
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -55,6 +55,24 @@ let
> [...]
> +        # NOTE: Replace "nixos-${config.system.nixos.release}" (after reading the release notes) on new releases
> +        # to update to a new stable release. You can also set this to
> +        # "nixos-unstable" for rolling-release style of updating.
> +        nixpkgs.url = "github:NixOS/nixpkgs/nixos-${config.system.nixos.release}";
> +      };
> +      outputs = inputs\@{ self, nixpkgs, ... }: {
> +        # NOTE: '${config.networking.hostName.default}' is the default hostname
> +        nixosConfigurations.${config.networking.hostName.default} = nixpkgs.lib.nixosSystem {

5eb57e293c1a4f0f864322a51a8dda60b1deb910 is incorrect, this should be `options`; `config.networking.hostName` is a string and will not have a `.default` under it.

The error was because you missed adding the `options` module arg at the top of the file. (I can't request changes on that region, unfortunately, due to limitations in the github webui.)
