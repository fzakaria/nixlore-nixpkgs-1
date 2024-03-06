From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/top-level: fail more helpfully on forbidden dependencies
Date: Wed, 06 Mar 2024 14:53:30 +0000
Message-ID: <262047.rc1514621653@nixpkgs.nixlore.dev>
In-Reply-To: <262047.patch.b7bb6be46fbc@nixpkgs.nixlore.dev>
References: <262047@nixpkgs.nixlore.dev> <262047.patch.b7bb6be46fbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262047#discussion_r1514621653
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -68,16 +68,23 @@ let
> [...]
> -    systemBuildClosure = pkgs.closureInfo { rootPaths = [ system.drvPath ]; };
> -    buildCommand = o.buildCommand + ''
> -      ln -sn $systemBuildClosure $out/build-closure
> -    '';
> -  });
> +  system = systemWithReplacedDependencies.overrideAttrs (o:
> +    lib.optionalAttrs config.system.includeBuildDependencies {
> +      systemBuildClosure = pkgs.closureInfo { rootPaths = [ system.drvPath ]; };

```suggestion
      systemBuildClosure = pkgs.closureInfo { rootPaths = [ systemWithReplacedDependencies.drvPath ]; };
```

Infinite recursion.
