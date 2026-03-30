From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fex: init module
Date: Mon, 30 Mar 2026 10:36:12 +0000
Message-ID: <379544.rc3008954216@nixpkgs.nixlore.dev>
In-Reply-To: <379544.patch.d351564da017@nixpkgs.nixlore.dev>
References: <379544@nixpkgs.nixlore.dev> <379544.patch.d351564da017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379544#discussion_r3008954216
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/fex.nix b/nixos/modules/virtualisation/fex.nix
> @@ -0,0 +1,337 @@
> [...]
> +        readOnly = true;
> +        description = ''
> +          The wrapped host and guest thunks for this library.
> +        '';
> +      };
> +
> +      overlayPaths = lib.mkOption {
> +        type = lib.types.listOf lib.types.str;

`convertConfig` is `lib.mapAttrs (_: value: ...)`, so it is a single-arg function (attrset -> attrset), not a two-arg one. the `builtins.isList` branch does `builtins.map convertConfig value` which applies this attrset->attrset function to each list element, if those elements are strings/ints (as the `settings` type allows) it errors with "expected a set but found a string". the `builtins.isAttrs` branch has the same problem, `convertConfig` gets applied to inner values (bools/strings/ints) which are not attrsets

extract the value conversion into a single-arg function and reuse it in both `mapAttrs` and the recursive branches
