From: "mastermach50" <mastermach50@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incorrect output from `nixos-rebuild` for resolving insecure package issue
Date: Sun, 16 Jun 2024 21:29:39 +0000
Message-ID: <320362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320362
X-GitHub-Login: mastermach50
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running `nixos-rebuild` it fails due to an insecure package.
To resolve this the output of `nixos-rebuild` recommends adding
```nix
{
  nixpkgs.config.permittedInsecurePackages = [
    "electron"
  ];
}
```
to the `configuration.nix` file (in my case for electron)

This is incorrect as the correct line that should be added must contain the package name and ver sion instead of just the package name (eg: `electron-27.3.11` instead of `electron`)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nixos-rebuild switch` while having an insecure package
2. Follow the instructions in the output

### Expected behavior
The output must specify `electron-27.3.11` instead of `electron` in the sample code.


### Additional context
This is the current (wrong) full output
```
       Known issues:
        - Electron version 27.3.11 is EOL

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) for `nixos-rebuild` you can add ‘electron’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "electron"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘electron’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "electron"
              ];
            }
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320362
