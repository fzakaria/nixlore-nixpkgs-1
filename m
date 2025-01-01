From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: link against Nix dependencies, fix Darwin builds, and add NixOS module
Date: Wed, 01 Jan 2025 20:23:23 +0000
Message-ID: <365493.rc1900456150@nixpkgs.nixlore.dev>
In-Reply-To: <365493.rc1900357389@nixpkgs.nixlore.dev>
References: <365493@nixpkgs.nixlore.dev> <365493.rc1900357389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365493#discussion_r1900456150
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/fluent-bit.nix b/nixos/modules/services/monitoring/fluent-bit.nix
> @@ -0,0 +1,109 @@
> [...]
> +        Note: Restricted evaluation blocks access to paths outside the Nix store.
> +        This means detecting content changes for mutable paths (i.e. not input or content-addressed) can't be done.
> +        As a result, `nixos-rebuild` won't reload/restart the systemd unit when mutable path contents change.
> +        `systemctl restart fluent-bit.service` must be used instead.
> +      '';
> +      example = "/etc/fluent-bit/fluent-bit.yaml";
> +    };
> +    configuration = lib.mkOption {

Does the RFC mandate the option be named `settings`? Outside of the option name, it seems like this is adhering to the RFC.

Generally I've been trying to expose options with names based on the program's command line options (in this case `fluent-bit` uses `--config` so I've expanded that to `configuration`) or their relevant config file field name (e.g. `graceLimit` based on `grace`).
