From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: link against Nix dependencies, fix Darwin builds, and add NixOS module
Date: Thu, 19 Dec 2024 11:53:24 +0000
Message-ID: <365493.rc1891692272@nixpkgs.nixlore.dev>
In-Reply-To: <365493.patch.3366b27e594b@nixpkgs.nixlore.dev>
References: <365493@nixpkgs.nixlore.dev> <365493.patch.3366b27e594b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365493#discussion_r1891692272
X-GitHub-Login: fpletz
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

This will only set `TimeoutStopSec` in the systemd service but not `service.grace` in the fluent-bit configuration file. While this is documented to a degree, the description does not mention this changes the timeout in the systemd service and thus kills the process. Calling the option the same as in the configuration makes this behavior pretty unintuitive.

IMHO this won't be a problem in most cases anyway since the default for `TimeoutStopSec` (or `DefaultTimeoutStopSec`) is 90s. If users change this, they have to deal with the consequences.

I would either remove this or explicitly mention in the documentation what it does and rename it accordingly.
