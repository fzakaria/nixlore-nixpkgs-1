From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system-path: add overrides
Date: Sun, 08 Jun 2025 19:26:01 +0000
Message-ID: <415090.rc2134805079@nixpkgs.nixlore.dev>
In-Reply-To: <415090.patch.b3455e4e52dc@nixpkgs.nixlore.dev>
References: <415090@nixpkgs.nixlore.dev> <415090.patch.b3455e4e52dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415090#discussion_r2134805079
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -8,8 +8,18 @@
> [...]
> +    map
> +      (
> +        pkg:
> +        lib.setPrio (
> +          if requiredPackagesPriority == null then
> +            ((pkg.meta.priority or lib.meta.defaultPriority) + 3)
> +          else
> +            requiredPackagesPriority

https://nix.dev/manual/nix/2.28/language/operators#attribute-selection

But:
1. only works with full attrpaths, can't be used for single variables
2. I MISUNDERSTOOD, it only check for defined/undefined, not null/non-null or truthy/falsy. Ignore my suggestion, I apologize for misinformation
