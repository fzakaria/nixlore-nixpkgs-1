From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: Expose the freeform results readonly via '_module.freeformConfig'
Date: Sat, 26 Apr 2025 19:00:09 +0000
Message-ID: <390952.rc2061546934@nixpkgs.nixlore.dev>
In-Reply-To: <390952.rc2026967714@nixpkgs.nixlore.dev>
References: <390952@nixpkgs.nixlore.dev> <390952.rc2026967714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390952#discussion_r2061546934
X-GitHub-Login: roberth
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

`_value` should have been fine, but iirc produces an infinite recursion. I'm not sure if we distilled a useful insight from the trace, but we've spent quite some time on this during OceanSprint 2025.
It's an ok workaround to me, and I believe the more consistent user-facing API is worth the workaround.
