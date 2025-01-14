From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Tue, 14 Jan 2025 22:26:26 +0000
Message-ID: <373201.rc1915694319@nixpkgs.nixlore.dev>
In-Reply-To: <373201.patch.d6215d0a6046@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev> <373201.patch.d6215d0a6046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#discussion_r1915694319
X-GitHub-Login: amozeo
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

`pkgs.callPackage` of NixOS configuration module/file is not how you evaluate NixOS configuration. if someone has `nixpkgs.source` defined in different file, or under `config` attrname, this will fail.
```suggestion
    if nixpkgsPath=$(runCmd nix-instantiate --eval --expr "((import <nixpkgs/nixos/eval-config.nix> { modules = [ '$NIXOS_CONFIG' ]; }).config.nixpkgs.source" 2>/dev/null | jq -r); then return; fi
```
or
```suggestion
    if nixpkgsPath=$(runCmd nix-instantiate --eval --expr "((import <nixpkgs> { config = {}; overlays = []; }).nixos (import '$NIXOS_CONFIG')).config.nixpkgs.source" 2>/dev/null | jq -r); then return; fi
```
