From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos-generate-config: add --flake option
Date: Thu, 06 Feb 2025 12:18:23 +0000
Message-ID: <379750.rc1944625511@nixpkgs.nixlore.dev>
In-Reply-To: <379750.r2598510181@nixpkgs.nixlore.dev>
References: <379750@nixpkgs.nixlore.dev> <379750.r2598510181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379750#discussion_r1944625511
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -55,6 +55,25 @@ let
> [...]
> +        # to update to a new stable release. You can also set this to
> +        # "nixos-unstable" for rolling-release style of updating.
> +        nixpkgs.url = "github:NixOS/nixpkgs/nixos-${config.system.nixos.release}";
> +      };
> +      outputs = inputs\@{ self, nixpkgs, ... }: {
> +        # NOTE: 'nixos' is the default hostname set by the installer
> +        nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
> +          system = "${pkgs.stdenv.hostPlatform.system}";

```suggestion
```

`nixpkgs.hostPlatform` should already get set in `hardware-configuration.nix`, and passing `system` to `lib.nixosSystem` is deprecated:

https://github.com/NixOS/nixpkgs/blob/121c18d6a6e71b70aac2bc9d39568bb90a4c45be/flake.nix#L52-L54
