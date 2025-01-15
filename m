From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Wed, 15 Jan 2025 06:57:11 +0000
Message-ID: <373201.rc1916029250@nixpkgs.nixlore.dev>
In-Reply-To: <373201.rc1915694319@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev> <373201.rc1915694319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#discussion_r1916029250
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -218,6 +218,27 @@ runCmd() {
> [...]
> +
> +    # Try config.nixpkgs.source from build file
> +    if [[ -z $buildingAttribute ]]; then
> +        if nixpkgsPath=$(runCmd nix-instantiate "$buildFile" -A "${attr:+$attr.}config.nixpkgs.source" 2>/dev/null | jq -r); then return; fi
> +    fi
> +
> +    # Try config.nixpkgs.source from NixOS config
> +    if nixpkgsPath=$(runCmd nix-instantiate --eval --expr "((import <nixpkgs> {}).callPackage $NIXOS_CONFIG {}).nixpkgs.source" 2>/dev/null | jq -r); then return; fi

Eh, you found the biggest hack of my proposal. Evaluating the whole NixOS configuration (with whatever `<nixpkgs>` is currently pointing to) is not generally possible: there may be errors due to newer options being used, or older being removed.

The only safe way is to use `pkgs.callPackage` to fill in whatever arguments the configuration.nix wants and evaluating *only* `nixpkgs.source` from the resuling attrset. This works as longs as users stick to the prescriptions I wrote in nixpkgs.source.description:

> In order to be evaluated before building the system, this option must be set in your configuration entry point (i.e. configuration.nix) and the value must not reference any of the NixOS module arguments (i.e. `config`, `pkgs`, etc.).
