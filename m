From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: Expose the freeform results readonly via '_module.freeformConfig'
Date: Thu, 03 Apr 2025 13:09:52 +0000
Message-ID: <390952.rc2026965697@nixpkgs.nixlore.dev>
In-Reply-To: <390952.patch.08522184ca25@nixpkgs.nixlore.dev>
References: <390952@nixpkgs.nixlore.dev> <390952.patch.08522184ca25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390952#discussion_r2026965697
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -228,6 +229,28 @@ let
> [...]
> +            readOnly = true;
> +            # TODO: Implement the type
> +            # type =
> +            #   if options._module.freeformType.value != null
> +            #   then options._module.freeformType.value
> +            #   # The value is the empty set. But we dont have a type yet for that.
> +            #   else (types.attrsOf types.bool);
> +            # default = type.emptyValue.value or { };

If we don't have any appropriate type, we can use types.raw as a fallback
