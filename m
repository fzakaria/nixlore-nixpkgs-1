From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: disallow setting config, options in specialArgs of evalModules
Date: Tue, 11 Mar 2025 20:16:41 +0000
Message-ID: <388834.rc1990069093@nixpkgs.nixlore.dev>
In-Reply-To: <388834.rc1988772434@nixpkgs.nixlore.dev>
References: <388834@nixpkgs.nixlore.dev> <388834.rc1988772434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388834#discussion_r1990069093
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -101,6 +102,7 @@ let
>                  , # This would be remove in the future, Prefer _module.check option instead.
>                    check ? true
>                  }:
> +    assert assertMsg (!specialArgs?config) "Do not set config in the specialArgs argument to evalModules.";

For `pkgs`, the current recommended way is to set `nixpkgs.pkgs` and add `"${modulesPath}/misc/nixpkgs/read-only.nix"` to `imports` in the NixOS module system. Outside of NixOS I'm not sure what would be the best way.

But that wouldn't be done here, as it'd be a layering violation to prevent setting `pkgs` in `evalModules`, because `pkgs` is not a standard module arg in the module system; it could be prevented  in `nixosSystem` or elsewhere if needed.

Anyway, `config` seemed like an easy win, which is why I addressed that. Assuming no fallout from that, then we could expand later.
