From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: Expose the freeform results readonly via '_module.freeformConfig'
Date: Thu, 03 Apr 2025 13:10:58 +0000
Message-ID: <390952.rc2026967714@nixpkgs.nixlore.dev>
In-Reply-To: <390952.patch.08522184ca25@nixpkgs.nixlore.dev>
References: <390952@nixpkgs.nixlore.dev> <390952.patch.08522184ca25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390952#discussion_r2026967714
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -228,6 +229,28 @@ let
> [...]
> +            # default = type.emptyValue.value or { };
> +            description = ''
> +              Read-only version of the freeform definitions. This includes all definitions that don't have matching options if the freeformType is set.
> +              Otherwise this is an empty attribute set.
> +            '';
> +            # Discards the value but keeps the definition
> +            # Which is then available via '.options._module.freeform.definitions'
> +            apply = _value: freeformConfig;

This is odd, not sure how that makes sense, the definition of this option seems entirely unnecessary with this, and apply is in general an antipattern
