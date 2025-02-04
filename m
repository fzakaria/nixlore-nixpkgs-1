From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Tue, 04 Feb 2025 19:47:06 +0000
Message-ID: <376988.rc1941798080@nixpkgs.nixlore.dev>
In-Reply-To: <376988.rc1941693375@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev> <376988.rc1941693375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#discussion_r1941798080
X-GitHub-Login: wolfgangwalther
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

Your suggestion implies that it would be correct to "take a fully elaborated system, remove *forbidden* attributes, and pass it to the nixos/nixpkgs module". This is not the case, unfortunately.

Some attributes are not incorrect per se, but can still be incorrectly passed on.
