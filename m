From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Tue, 11 Jun 2024 15:13:02 +0000
Message-ID: <313497.rc1635066173@nixpkgs.nixlore.dev>
In-Reply-To: <313497.patch.1923fac7d0f1@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev> <313497.patch.1923fac7d0f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#discussion_r1635066173
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-option/nixos-option.nix b/pkgs/tools/nix/nixos-option/nixos-option.nix
> @@ -0,0 +1,134 @@
> [...]
> +      mapAttrsRecursive' = safeMapAttrsRecursiveCond (x: !lib.isDerivation x);
> +    in
> +      if lib.isAttrs config
> +      then lib.concatStringsSep "\n" (lib.collect lib.isString (mapAttrsRecursive' renderShort config))
> +      else renderShort [] config;
> +
> +in
> +  if !lib.hasAttrByPath path' nixos.config

Stylistic issue: 

instead of `if !P then A else B`
use `if P then B else A`.
