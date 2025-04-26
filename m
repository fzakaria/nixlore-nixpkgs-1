From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: Expose the freeform results readonly via '_module.freeformConfig'
Date: Sat, 26 Apr 2025 18:46:55 +0000
Message-ID: <390952.rc2061541893@nixpkgs.nixlore.dev>
In-Reply-To: <390952.patch.08522184ca25@nixpkgs.nixlore.dev>
References: <390952@nixpkgs.nixlore.dev> <390952.patch.08522184ca25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390952#discussion_r2061541893
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -228,6 +229,28 @@ let
> [...]
> +            #   else (types.attrsOf types.bool);
> +            # default = type.emptyValue.value or { };
> +            description = ''
> +              Read-only version of the freeform definitions. This includes all definitions that don't have matching options if the freeformType is set.
> +              Otherwise this is an empty attribute set.
> +            '';
> +            # Discards the value but keeps the definition
> +            # Which is then available via '.options._module.freeform.definitions'

The type-based option value is never computed, so it can't *technically* be discarded.
```suggestion
            # It's currently(?) not possible to compute the option value normally, using the type.
            # Instead, we set it directly here, without evaluating the merge result from the type.
```
