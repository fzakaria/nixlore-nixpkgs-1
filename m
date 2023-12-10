From: "nanachi-gh" <nanachi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bitwarden
Date: Sun, 10 Dec 2023 06:24:08 +0000
Message-ID: <273283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273283
X-GitHub-Login: nanachi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build bitwarden

### Build log

```
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/xmi0h8i4zqbhnswlhbsl6ikvdacaydqp-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'buildInputs' of derivation 'shell'

         at /nix/store/xmi0h8i4zqbhnswlhbsl6ikvdacaydqp-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:395:7:

          394|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          395|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          396|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       … while evaluating derivation 'bitwarden-2023.10.1'
         whose name attribute is located at /nix/store/xmi0h8i4zqbhnswlhbsl6ikvdacaydqp-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'installPhase' of derivation 'bitwarden-2023.10.1'

         at /nix/store/xmi0h8i4zqbhnswlhbsl6ikvdacaydqp-nixpkgs/nixpkgs/pkgs/tools/security/bitwarden/default.nix:132:3:

          131|
          132|   installPhase = ''
             |   ^
          133|     runHook preInstall

       … from call site

         at /nix/store/xmi0h8i4zqbhnswlhbsl6ikvdacaydqp-nixpkgs/nixpkgs/pkgs/stdenv/generic/check-meta.nix:487:16:

          486|         {
          487|           no = handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; };
             |                ^
          488|           warn = handleEvalWarning { inherit meta attrs; } { inherit (validity) reason errormsg; };

       … while calling 'handleEvalIssue'

         at /nix/store/xmi0h8i4zqbhnswlhbsl6ikvdacaydqp-nixpkgs/nixpkgs/pkgs/stdenv/generic/check-meta.nix:250:38:

          249|
          250|   handleEvalIssue = { meta, attrs }: { reason , errormsg ? "" }:
             |                                      ^
          251|     let

       error: Package ‘electron-25.9.0’ in /nix/store/xmi0h8i4zqbhnswlhbsl6ikvdacaydqp-nixpkgs/nixpkgs/pkgs/development/tools/electron/binary/generic.nix:35 is marked as insecure, refusing to evaluate.


       Known issues:
        - Electron version 25.9.0 is EOL

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) for `nixos-rebuild` you can add ‘electron-25.9.0’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "electron-25.9.0"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘electron-25.9.0’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "electron-25.9.0"
              ];
            }

```

### Additional context



### Notify maintainers
@amarshall 
@Kiwi 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 24.05 (Uakari), 24.05pre554642.f5c27c6136db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(kunny): `"home-manager, nixpkgs"`
 - nixpkgs: `/home/kunny/.nix-defexpr/channels/nixpkgs`

```

---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273283
