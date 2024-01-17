From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.nixpkgs-check-by-name: Minor improvements
Date: Wed, 17 Jan 2024 14:37:34 +0000
Message-ID: <281399.r1827452325@nixpkgs.nixlore.dev>
In-Reply-To: <281399@nixpkgs.nixlore.dev>
References: <281399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281399#pullrequestreview-1827452325
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Adding `NIX_PATH` as an active environment variable makes this part of a small but non-zero crew in nixpkgs:

```
$ rg -w NIX_PATH -g '*.nix' | rg -v '#'
nixos/modules/config/nix-channel.nix:          export NIX_PATH="$HOME/.nix-defexpr/channels''${NIX_PATH:+:$NIX_PATH}"
nixos/modules/config/nix-channel.nix:      NIX_PATH = cfg.nixPath;
nixos/modules/tasks/auto-upgrade.nix:        inherit (config.environment.sessionVariables) NIX_PATH;
nixos/modules/virtualisation/digital-ocean-init.nix:        NIX_PATH = concatStringsSep ":" [
nixos/modules/virtualisation/amazon-init.nix:    export NIX_PATH=nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels
nixos/tests/misc.nix:          machine.succeed('[ -n "$NIX_PATH" ]')
nixos/modules/services/continuous-integration/jenkins/default.nix:          As a base environment, jenkins receives NIX_PATH from
nixos/modules/services/continuous-integration/jenkins/default.nix:            lib.filterAttrs (n: v: builtins.elem n [ "NIX_PATH" ])
nixos/modules/services/continuous-integration/gocd-server/default.nix:          As a base environment, gocd-server receives NIX_PATH from
nixos/modules/services/continuous-integration/gocd-server/default.nix:            lib.filterAttrs (n: v: builtins.elem n [ "NIX_PATH" ])
nixos/modules/services/continuous-integration/gocd-agent/default.nix:          As a base environment, Go.CD agent receives NIX_PATH from
nixos/modules/services/continuous-integration/gocd-agent/default.nix:            lib.filterAttrs (n: v: builtins.elem n [ "NIX_PATH" ])
pkgs/top-level/nixpkgs-basic-release-checks.nix:    export NIX_PATH=nixpkgs=$TMPDIR/barf.nix
pkgs/top-level/make-tarball.nix:    export NIX_PATH=nixpkgs=$TMPDIR/barf.nix
```

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
