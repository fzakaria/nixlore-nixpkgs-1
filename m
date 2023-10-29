From: "fazo96" <fazo96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: heroic
Date: Sun, 29 Oct 2023 11:10:23 +0000
Message-ID: <264156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264156
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. add `heroic` to `environment.systemPackages` on unstable
2. `sudo nixos-rebuild switch --upgrade`

### Build log

```
   … while evaluating derivation 'heroic-unwrapped-2.9.2'
         whose name attribute is located at /nix/store/bmcm18ngcq3pplprdkypa348qmi8lcps-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:300:7

       … while evaluating attribute 'installPhase' of derivation 'heroic-unwrapped-2.9.2'

         at /nix/store/bmcm18ngcq3pplprdkypa348qmi8lcps-nixos/nixos/pkgs/games/heroic/default.nix:75:3:

           74|   # https://github.com/electron/electron/issues/32317
           75|   installPhase = let
             |   ^
           76|     binPlatform = if stdenv.isDarwin then "darwin" else "linux";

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

       error: Package ‘electron-24.8.6’ in /nix/store/bmcm18ngcq3pplprdkypa348qmi8lcps-nixos/nixos/pkgs/development/tools/electron/binary/generic.nix:35 is marked as insecure, refusing to evaluate.

```

### Additional context

The package is locked to Electron 24 by this PR it seems https://github.com/NixOS/nixpkgs/pull/254075 but Electron 24 is EOL now so it doesn't build

### Notify maintainers

@aidalgol 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[fazo@namyra:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7, NixOS, 23.11 (Tapir), 23.11pre537656.7c9cc5a6e5d3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"home-manager, nixos"`
 - channels(fazo): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264156
