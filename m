From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/top-level: fail more helpfully on forbidden dependencies
Date: Wed, 06 Mar 2024 14:59:26 +0000
Message-ID: <262047.rc1514634589@nixpkgs.nixlore.dev>
In-Reply-To: <262047.patch.b7bb6be46fbc@nixpkgs.nixlore.dev>
References: <262047@nixpkgs.nixlore.dev> <262047.patch.b7bb6be46fbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262047#discussion_r1514634589
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -293,7 +302,11 @@ in
>          ''
>            if [[ $forbiddenDependenciesRegex != "" && -n $closureInfo ]]; then
>              if forbiddenPaths="$(grep -E -- "$forbiddenDependenciesRegex" $closureInfo/store-paths)"; then
> -              echo -e "System closure $out contains the following disallowed paths:\n$forbiddenPaths"
> +              ${config.nix.package}/bin/nix-store --load-db < $closureInfo/registration --store $PWD

This won't work in cross compilation.
```suggestion
              ${pkgs.buildPackages.nix}/bin/nix-store --load-db < $closureInfo/registration --store $PWD
```
and same below.
