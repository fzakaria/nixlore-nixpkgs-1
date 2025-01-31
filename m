From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: link against Nix dependencies, fix Darwin builds, and add NixOS module
Date: Fri, 31 Jan 2025 18:00:11 +0000
Message-ID: <365493.rc1937721673@nixpkgs.nixlore.dev>
In-Reply-To: <365493.rc1900357389@nixpkgs.nixlore.dev>
References: <365493@nixpkgs.nixlore.dev> <365493.rc1900357389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365493#discussion_r1937721673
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

Should we also rename `configurationFile` to `settingsFile`? It seems like we go either:

1. `configuration` + `configurationFile`
2. `settings` + `configurationFile`
3. `settings` + `settingsFile`

2 feels like a non-option because from names only, it's not obvious that `configurationFile` is related to `settings`.

I don't think the name necessarily needs to indicate that it follows a specific pattern (it's really the shape/behavior that matters) but I'm not adamant here about enforcing or breaking naming convention.
