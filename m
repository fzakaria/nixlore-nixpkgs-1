From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: link against Nix dependencies, fix Darwin builds, and add NixOS module
Date: Thu, 19 Dec 2024 17:59:05 +0000
Message-ID: <365493.rc1892922125@nixpkgs.nixlore.dev>
In-Reply-To: <365493.rc1891692272@nixpkgs.nixlore.dev>
References: <365493@nixpkgs.nixlore.dev> <365493.rc1891692272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365493#discussion_r1892922125
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/fluent-bit.nix b/nixos/modules/services/monitoring/fluent-bit.nix
> @@ -0,0 +1,107 @@
> [...]
> +      default = 5;
> +      description = ''
> +        The grace time in `seconds` as an integer value. The engine loop uses a grace timeout to define the wait time before exiting.
> +
> +        The `service.grace` option in the Fluent Bit configuration should be ≤ this option.
> +      '';
> +      example = 30;
> +    };

Hmm how about renaming it `graceLimit` and changing the type from `int` to `null | int | str` with the default set to `null`?

That way we default to `DefaultTimeoutStopSec` but still allow overrides (e.g. in case `DefaultTimeoutStopSec` is lowered or a user wants a more aggressive shutdown timeout).

If we omit it, then people need to set `systemd.services.fluent-bit.serviceConfig.TimeoutStopSec` like how I'm setting `LogsDirectory` in the NixOS module test. It's not the end of the world, but it feels a bit awkward needing to reach into the module yourself compared to having an exposed interface.

Setting it via `configuration.service.grace` is a non-option IMO since it looks confusing when both `configuration` and `configurationFile` are set and `configuration.service.grace` still has some effect.
