From: "Paulie420" <Paulie420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: syncterm
Date: Sat, 13 Jan 2024 02:12:02 +0000
Message-ID: <280637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280637
X-GitHub-Login: Paulie420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. nix-shell -p syncterm

### Build log

```
`$ nix-shell -p syncterm
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/g1j5nh72wxnprc8dliz11ggy6w7ki7rm-nixos-23.11/nixos/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'buildInputs' of derivation 'shell'

         at /nix/store/g1j5nh72wxnprc8dliz11ggy6w7ki7rm-nixos-23.11/nixos/pkgs/stdenv/generic/make-derivation.nix:395:7:

          394|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          395|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          396|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       error: Package ‘syncterm-1.1’ in /nix/store/g1j5nh72wxnprc8dliz11ggy6w7ki7rm-nixos-23.11/nixos/pkgs/applications/terminal-emulators/syncterm/default.nix:38 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
`
```

### Additional context
This is my first time entering an issue, but I really need his terminal software for BBSing; syncterm is broke regardless of how I try to build. Whether its in my configuration.nix or I use nix-shell, etc etc.

On Arch, there was just a really simple Add overrideAttrs where needed solution - I hope I'm giving enough information here, and if I'm not please inform me how to better report; I don't mind doing more work to help NixOS, but learning... I'll do anything I can to help repair the syncterm package, and know the developer if I need to find out more information. Thanks!!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280637
