From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: link against Nix dependencies, fix Darwin builds, and add NixOS module
Date: Wed, 05 Feb 2025 13:27:11 +0000
Message-ID: <365493.rc1942944791@nixpkgs.nixlore.dev>
In-Reply-To: <365493.rc1900357389@nixpkgs.nixlore.dev>
References: <365493@nixpkgs.nixlore.dev> <365493.rc1900357389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365493#discussion_r1942944791
X-GitHub-Login: arianvp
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

If we want to make that clear in the docs; we could perhaps set 

```
default = yamlFormat.generate "fluent-bit.yaml" cfg.settings;
defaultText = literalExpression ''yamlFormat.generate "fluent-bit.yaml" cfg.settings'';
```

for `configurationFile`. instead of the `if configurationFile != null` stuff we do atm.
