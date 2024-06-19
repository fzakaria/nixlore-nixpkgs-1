From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Wed, 19 Jun 2024 21:01:12 +0000
Message-ID: <313497.rc1646685597@nixpkgs.nixlore.dev>
In-Reply-To: <313497.rc1635066173@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev> <313497.rc1635066173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#discussion_r1646685597
X-GitHub-Login: FireyFly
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

Hm, that was intentional since I found it easier to read (kind of as an "early return" of sorts, taking care of the error case first) but I'm happy to rephrase it if it's easier to read without the negation
