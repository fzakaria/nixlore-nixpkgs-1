From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-path: Deprecate `environment.defaultPackages` option
Date: Tue, 03 Nov 2026 23:12:23 +0000
Message-ID: <263295.rc4461576587@nixpkgs.nixlore.dev>
In-Reply-To: <263295.patch.3080344bf32a@nixpkgs.nixlore.dev>
References: <263295@nixpkgs.nixlore.dev> <263295.patch.3080344bf32a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263295#discussion_r4461576587
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -224,5 +225,8 @@ in
>        '';
>      };
>  
> +    warnings =
> +      lib.optional (config.environment.defaultPackages != [ ])
> +        "`environment.defaultPackages` is set to a non-empty value in ${(lib.elemAt options.environment.defaultPackages.definitionsWithLocations 0).file}. It is highly recommended to set it to `[]`. The `environment.defaultPackages` option will be removed in a future release.";

Only relevant if the above suggestion does not end up getting used
This warning will trigger for the default configuration like
```
evaluation warning: `environment.defaultPackages` is set to a non-empty value in <nixpkgs>/nixos/modules/config/system-path.nix. It is highly recommended to set it to `[]`. The `environment.defaultPackages` option will be removed in a future release.
```
This is very confusing because it tells users that the problem is with `system-path.nix`, which they aren't controlling. Meanwhile they're told to set `defaultPackages`, while also being told that that very option will be removed in a future release!
