From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.gpu-vulkan-middle: 0.1.0.75 -> 0.1.0.76
Date: Tue, 01 Jul 2025 09:53:19 +0000
Message-ID: <421444.rc2177070323@nixpkgs.nixlore.dev>
In-Reply-To: <421444.patch.de746fbecefc@nixpkgs.nixlore.dev>
References: <421444@nixpkgs.nixlore.dev> <421444.patch.de746fbecefc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421444#discussion_r2177070323
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1315,6 +1315,21 @@ self: super:
> [...]
> +  gpu-vulkan-middle = overrideCabal (drv: {
> +    version =
> +      let
> +        fixed = "0.1.0.76";
> +      in
> +      lib.warnIf (lib.versionAtLeast drv.version fixed)
> +        "haskellPackages.gpu-vulkan-middle: default version ${drv.version} >= ${fixed}, consider dropping override"
> +        fixed;

Ah, we don't have #413299 on master, yet :/
