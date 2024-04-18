From: "MathisWellmann" <MathisWellmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package `buildkite-agent` doesn't support plugins
Date: Thu, 18 Apr 2024 14:28:27 +0000
Message-ID: <305065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305065
X-GitHub-Login: MathisWellmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `buildkite-agent` [package](pkgs/development/tools/continuous-integration/buildkite-agent/default.nix) does not work when using any buildkite plugins as described here: https://github.com/buildkite/agent/issues/2734
The reason is that the plugins are just bash scripts and expect  `/bin/bash` to exist which is not the case in `NixOS`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Execute any bash script that contains `#!/bin/bash` 

### Expected behavior
The package `buildkite-agent` should we aware of this and alias the `/bin/bash` path, not sure what the optimal way to achieve this is.

### Additional context:
The module that I use for the buildkite agent:
```nix
# `modules/buildkite.nix`
{
  pkgs,
  lib,
  config,
  ...
}: {
  options = {
    buildkite_agent = lib.mkOption {
      default = "meshify";
      description = "The buildkite agent name that will show up in the web inferface.";
    };
    buildkite_queue = lib.mkOption {
      default = "default-queue";
      description = "The buildkite queue that will be used.";
    };
  };

  config = {
    services.buildkite-agents.${config.buildkite_agent} = {
      enable = true;
      name = "${config.buildkite_agent}";
      # Copy the raw token string into that file and make root the owner.
      tokenPath = /var/buildkite/token_${config.buildkite_agent};
      # To be able to clone private repos, create an ssh key. E.g:
      # ssh-keygen -t rsa -b 4096
      # Then add this key to the repos `deploy keys` section in the settings.
      # See: https://buildkite.com/docs/agent/v3/github-ssh-keys
      privateSshKeyPath = /var/buildkite/ssh_key_${config.buildkite_agent};

      tags = {
        queue = config.buildkite_queue;
      };

      # tools needed for basic nix-build
      runtimePackages = [
        pkgs.gnutar
        pkgs.bash
        pkgs.nix
        pkgs.gzip
        pkgs.git
      ];
      extraConfig = ''
        plugins-path: /var/buildkite/plugins
        hooks-path: /var/buildkite/hooks
      '';
    };
  };
}
```

The containerized configuration:
```nix
containers.buildkiteTest = {
    autoStart = true;

    config = {
      config,
      pkgs,
      lib,
      ...
    }: {
      imports = [
        ./../../modules/buildkite.nix
      ];
      buildkite_agent = "meshify-test";
      buildkite_queue = "nixos";

      networking = {
        firewall.enable = true;
        # Use systemd-resolved inside the container
        # Workaround for bug https://github.com/NixOS/nixpkgs/issues/162686
        useHostResolvConf = lib.mkForce false;
      };

      services.resolved.enable = true;

      system.stateVersion = "23.11";
      nix.settings.experimental-features = ["nix-command" "flakes"];
    };
  };
```

### Notify maintainers
@pawelpacana @zimbatm @jsoo1 @techknowlogick

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.24, NixOS, 24.05 (Uakari), 24.05.20240412.cfd6b5f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(magewe): `"nixos-23.11"`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/yy5l09gfsagkv8rswblknmsjc2gyr20d-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305065
