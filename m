From: "TheNeikos" <TheNeikos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enabling `hardware.sane.dsseries.enable` prompts for wrong package name for unfree predicate
Date: Wed, 10 Apr 2024 13:55:20 +0000
Message-ID: <303116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303116
X-GitHub-Login: TheNeikos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Enabling `hardware.sane.dsseries.enable` without allowing unfree packages causes the following error:

```
error:
       … while evaluating attribute 'nodes'

         at «string»:4:25:

            3|                       (deploy // {
            4|                         nodes = {
             |                         ^
            5|                           inherit (deploy.nodes) "host";

       … while evaluating attribute 'host'

         at «string»:5:49:

            4|                         nodes = {
            5|                           inherit (deploy.nodes) "host";
             |                                                 ^
            6|                         };

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘libsane-dsseries-1.0.5-1’ in /nix/store/450afzqlzzgw6wnyc3dwysf3i5yxyqkr-source/pkgs/applications/graphics/sane/backends/dsseries/default.nix:47 has an unfree license (‘unfree’), refusing to evaluate.

       a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnfree = true; }
       in configuration.nix to override this.

       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
             "libsane-dsseries-1.0.5-1"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
```

The suggested fix for `allowUnfreePredicate` is wrong as it contains the version, where as only the package name should be used.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set the option
2. Build it
3. See the error

### Expected behavior
The error message should not contain the version


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.25, NixOS, 24.05 (Uakari), 24.05.20240408.4cba8b5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(neikos): `"home-manager"`
 - channels(root): `"nixos-21.11.337114.9887f024766"`
 - nixpkgs: `/nix/store/450afzqlzzgw6wnyc3dwysf3i5yxyqkr-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303116
