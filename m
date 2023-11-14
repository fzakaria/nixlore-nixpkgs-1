From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: todoist-electron: pname seems wrong
Date: Tue, 14 Nov 2023 18:50:08 +0000
Message-ID: <267508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267508
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
todoist-electron is unfree, so I have `"todoist-electron"` in my `allowUnfreePredicate`. However, I recently cannot evaluate my configuration regardless:
```
$ home-manager --flake .#default -b old build
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'home-manager-generation'
         whose name attribute is located at /nix/store/0y446mjvwzrhv723jh0lpkaz9gw8jzbq-source/pkgs/stdenv/generic/make-derivation.nix:311:7

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'

         at /nix/store/0y446mjvwzrhv723jh0lpkaz9gw8jzbq-source/pkgs/build-support/trivial-builders/default.nix:87:14:

           86|       enableParallelBuilding = true;
           87|       inherit buildCommand name;
             |              ^
           88|       passAsFile = [ "buildCommand" ]

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘todoist-electron-8.9.3’ in /nix/store/0y446mjvwzrhv723jh0lpkaz9gw8jzbq-source/pkgs/applications/misc/todoist-electron/default.nix:40 has an unfree license (‘unfree’), refusing to evaluate.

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
             "todoist-electron-8.9.3"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
```
From the fact it says I should include `"todoist-electron-8.9.3"` in my `allowUnfreePredicate`, I assume that #264333 has somehow caused the (p)name of the package to change. Or the newly-added appimage machinery is mangling things somehow?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nix run nixpkgs/nixos-unstable#todoist-electron`
2. See `error: Package ‘todoist-electron-8.9.3’ in /nix/store/0y446mjvwzrhv723jh0lpkaz9gw8jzbq-source/pkgs/applications/misc/todoist-electron/default.nix:40 has an unfree license (‘unfree’), refusing to evaluate.`

### Expected behavior
todoist-electron should already be allowed by my configuration, without having to hardcode the version number (or do shenanigans to allow any package matching `todoist-electron-*` or whatever).

### Notify maintainers

@kylesferrazza @pokon548

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.0, NixOS, 23.11 (Tapir), 23.11.20231104.85f1ba3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267508
