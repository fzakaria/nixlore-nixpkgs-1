From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Wed, 15 Jan 2025 13:50:54 +0000
Message-ID: <373201.rc1916686068@nixpkgs.nixlore.dev>
In-Reply-To: <373201.rc1915694319@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev> <373201.rc1915694319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#discussion_r1916686068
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

I was wrong, I've found out about `_module.check = false` and for what I've tested so far it seems to be working. I can evaluate a configuration with errors and extract the `config.nixpkgs.source`.
