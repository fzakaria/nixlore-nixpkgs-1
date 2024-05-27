From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Mon, 27 May 2024 21:21:38 +0000
Message-ID: <313497.rc1616397093@nixpkgs.nixlore.dev>
In-Reply-To: <313497.patch.1923fac7d0f1@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev> <313497.patch.1923fac7d0f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#discussion_r1616397093
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-option/nixos-option.nix b/pkgs/tools/nix/nixos-option/nixos-option.nix
> @@ -0,0 +1,134 @@
> [...]
> +    in
> +      if lib.isAttrs config
> +      then lib.concatStringsSep "\n" (lib.collect lib.isString (mapAttrsRecursive' renderShort config))
> +      else renderShort [] config;
> +
> +in
> +  if !lib.hasAttrByPath path' nixos.config
> +  then throw "Couldn't resolve config path '${lib.showOption path'}'"

perhaps it would be worth it not to `throw` here, and instead return some structured error which the wrapper script can display nicely?

The output for nonexistent config options is the only thing which feels worse than in the old version to me.
