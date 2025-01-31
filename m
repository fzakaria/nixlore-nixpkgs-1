From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: link against Nix dependencies, fix Darwin builds, and add NixOS module
Date: Fri, 31 Jan 2025 08:14:59 +0000
Message-ID: <365493.rc1936836456@nixpkgs.nixlore.dev>
In-Reply-To: <365493.rc1900357389@nixpkgs.nixlore.dev>
References: <365493@nixpkgs.nixlore.dev> <365493.rc1900357389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365493#discussion_r1936836456
X-GitHub-Login: Scrumplex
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

IMO, it is more user-friendly to call it `settings`. That way, users can tell at a glance that it is a structured configuration option adhering to the `settings`-pattern.
