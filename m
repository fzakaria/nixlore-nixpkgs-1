From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Tue, 04 Feb 2025 18:21:27 +0000
Message-ID: <376988.rc1941693375@nixpkgs.nixlore.dev>
In-Reply-To: <376988.patch.0a1937114613@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev> <376988.patch.0a1937114613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#discussion_r1941693375
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -416,6 +404,18 @@ in
> [...]
> +            && (opt.hostPlatform.isDefined -> builtins.isAttrs cfg.hostPlatform -> !(cfg.hostPlatform ? parsed))
> +            && (builtins.isAttrs cfg.localSystem -> !(cfg.localSystem ? parsed))
> +            && (builtins.isAttrs cfg.crossSystem -> !(cfg.crossSystem ? parsed));
> +          message = ''
> +            Passing fully elaborated systems to `nixpkgs.localSystem`, `nixpkgs.crossSystem`, `nixpkgs.buildPlatform`
> +            or `nixpkgs.hostPlatform` will break composability of package sets in nixpkgs. For example, pkgs.pkgsStatic
> +            would not work in modules anymore.
> +          '';

> In nixvim we had to bisect in order to find this PR; we had this error:
> 
> ```
> error: assertion '(((builtins).isAttrs localSystem) -> (! ((localSystem) ? parsed)))' failed
>        at /nix/store/2cxciy0vg27dg357nm08gvgmr00j1f90-source/pkgs/top-level/default.nix:51:1
> ```

I guess this assertion is intended to solve this, but it seems that the top-level assertion is being checked before the `assertions` option is checked, because `pkgs` itself is needed before module-option assertions can be checked?
