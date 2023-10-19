From: "rouven0" <rouven0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: borgmatic: flake check fails when `services.borgmatic.settings.location isn't present
Date: Thu, 19 Oct 2023 10:18:59 +0000
Message-ID: <262020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262020
X-GitHub-Login: rouven0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
#247540 introduced a deprecation warning for the `services.borgmatic.settings.location` option.
Upon following the warning and moving all options out of the `location` option and removing it, the build fails with the following error:
```nix
error:
       … while calling the 'getAttr' builtin

         at /builtin/derivation.nix:19:19: (source not available)

       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'location' missing

       at /nix/store/4smdp3v5a9bcg1hpdhl2hs70rq385ykq-source/nixos/modules/services/backup/borgmatic.nix:84:44:

           83|     warnings = []
           84|       ++ optional (cfg.settings != null && cfg.settings.location != null)
             |                                            ^
           85|         "`services.borgmatic.settings.location` is deprecated, please move your options out of sections to the global scope"
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure the `borgmatic` service without using the `location` option
2. Build the configuration

### Expected behavior
Build succeeds.

### Alternatives considered
As a temporary workaround, I tried setting `services.borgmatic.settings.location` to an empty set but then borgmatic fails to parse the config file.

### Notify maintainers
@imlonghao

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7, NixOS, 23.11 (Tapir), 23.11.20231016.ca012a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262020
