From: "tormeh" <tormeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Freetube
Date: Sun, 29 Oct 2023 02:18:48 +0000
Message-ID: <264075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264075
X-GitHub-Login: tormeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build system configuration with Freetube in it.

### Build log

```
       … while evaluating derivation 'freetube-0.19.1'
         whose name attribute is located at /nix/store/bmcm18ngcq3pplprdkypa348qmi8lcps-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:300:7

       … while evaluating attribute 'postFixup' of derivation 'freetube-0.19.1'

         at /nix/store/bmcm18ngcq3pplprdkypa348qmi8lcps-nixos/nixos/pkgs/applications/video/freetube/default.nix:39:3:

           38|   # Electron version is set to 22 in order to match upstream
           39|   postFixup = ''
             |   ^
           40|     makeWrapper ${electron_22}/bin/electron $out/bin/${pname} \

       … from call site

         at /nix/store/bmcm18ngcq3pplprdkypa348qmi8lcps-nixos/nixos/pkgs/stdenv/generic/check-meta.nix:449:16:

          448|         {
          449|           no = handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; };
             |                ^
          450|           warn = handleEvalWarning { inherit meta attrs; } { inherit (validity) reason errormsg; };

       … while calling 'handleEvalIssue'

         at /nix/store/bmcm18ngcq3pplprdkypa348qmi8lcps-nixos/nixos/pkgs/stdenv/generic/check-meta.nix:226:38:

          225|
          226|   handleEvalIssue = { meta, attrs }: { reason , errormsg ? "" }:
             |                                      ^
          227|     let

       error: Package ‘electron-22.3.27’ in /nix/store/bmcm18ngcq3pplprdkypa348qmi8lcps-nixos/nixos/pkgs/development/tools/electron/binary/generic.nix:35 is marked as insecure, refusing to evaluate.


       Known issues:
        - Electron version 22.3.27 is EOL

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) for `nixos-rebuild` you can add ‘electron-22.3.27’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "electron-22.3.27"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘electron-22.3.27’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "electron-22.3.27"
              ];
            }
```

### Additional context

See https://github.com/NixOS/nixpkgs/issues/263654 and https://github.com/NixOS/nixpkgs/pull/263685 for the exact same issue with Morgen.

Electron version lock seems to have been introduced with https://github.com/NixOS/nixpkgs/pull/252061 .

Upstream seems to be at Electron 27: https://github.com/FreeTubeApp/FreeTube/blob/development/yarn.lock#L3468 .

### Notify maintainers

@ryneeverett and @alyaeanyx 

### Metadata

```console
[tormod@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7, NixOS, 23.11 (Tapir), 23.11pre537656.7c9cc5a6e5d3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264075
