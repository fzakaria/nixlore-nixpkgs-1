From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: webcord on nixos-23.05
Date: Sat, 11 Nov 2023 15:49:36 +0000
Message-ID: <266879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266879
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *webcord* on nixos-23.05

### Build log

```
 Known issues:
  - Electron version 24.8.6 is EOL

 You can install it anyway by allowing this package, using the
 following methods:

 a) To temporarily allow all insecure packages, you can use an environment
    variable for a single invocation of the nix tools:

      $ export NIXPKGS_ALLOW_INSECURE=1

  Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
  (Flake) command, `--impure` must be passed in order to read this
  environment variable.

 b) for `nixos-rebuild` you can add ‘electron-24.8.6’ to
    `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
    like so:

      {
        nixpkgs.config.permittedInsecurePackages = [
          "electron-24.8.6"
        ];
      }

 c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
    ‘electron-24.8.6’ to `permittedInsecurePackages` in
    ~/.config/nixpkgs/config.nix, like so:

      {
        permittedInsecurePackages = [
          "electron-24.8.6"
        ];
      }
(use '--show-trace' to show detailed location information)
```

### Additional context

It seems to work if you update to electron 25

```nix
pkgs.webcord.override {
  electron_24 = pkgs.electron_25;
}
```

### Notify maintainers

@huantianad 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.59, NixOS, 23.05 (Stoat), 23.05.20231106.41de143`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - nixpkgs: `/nix/store/s02jdlqmv902b0y19jy4kybl86ylwvvy-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266879
