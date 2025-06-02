From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opentelemetry-collector: validate config
Date: Mon, 02 Jun 2025 16:36:17 +0000
Message-ID: <392701.rc2121659282@nixpkgs.nixlore.dev>
In-Reply-To: <392701.patch.0a5bba0f15be@nixpkgs.nixlore.dev>
References: <392701@nixpkgs.nixlore.dev> <392701.patch.0a5bba0f15be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392701#discussion_r2121659282
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/opentelemetry-collector.nix b/nixos/modules/services/monitoring/opentelemetry-collector.nix
> @@ -19,6 +19,19 @@ let
> [...]
> +      settingsFormat.generate "config.yaml" cfg.settings
> +    else
> +      cfg.configFile;
> +  conf =
> +    if cfg.validateConfigFile then
> +      pkgs.runCommandLocal "config.yaml" { inherit generatedConf; } ''
> +        cp $generatedConf $out
> +        ${getExe opentelemetry-collector} validate --config=file:$out

If someone currently uses a local file path as *configFile*, e.g. because it contains secrets and therefore should not be in the Nix store, then this PR will fail *by default* (since *validateConfigFile* defaults to `true`).
This also applies to systems like *agenix* and others.

Luckily it fails in the *cp* up there, and does *not* copy the file to the store which would be a security issue.

Can we somehow check whether the *configFile* is in the store and only run the validator then?

Here's a quick one-line reproducer:

```bash
nix build --no-link --print-build-logs --print-out-paths --impure --expr '((import ./. {}).nixos { imports = [ ./nixos/modules/virtualisation/lxc-container.nix ({ config = { services.opentelemetry-collector = { enable = true; configFile = "/etc/machine-id"; }; }; }) ]; }).toplevel'
```

(if */etc/machine-id* is not a regular file in your */etc* you can replace it with something else)
