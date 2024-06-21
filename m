From: "relief-melone" <relief-melone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Logseq won't install anymore with electron 28
Date: Fri, 21 Jun 2024 15:22:05 +0000
Message-ID: <321540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321540
X-GitHub-Login: relief-melone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Logseq cannot be installed anymore because of the electron version being used has reached EOL. Previously this could be mitigated by adding the version to permittedInsecurePackages. However this does not work anymore

### Steps To Reproduce
Steps to reproduce the behavior:
1. add Logseq to user packages and electron to the permittedInsecurePackages
```nix
{ pkgs, ...}:{
  users.users.my-user.packages = with pkgs; [
    logseq
  ];

   nixpkgs.config.permittedInsecurePackages = [ 
    # I tried all different types of the packages as you can see
    "electron_28"
    "electron-28.3.3"
    "electron_28.3.3"
    "electron_27"
    "electron_27.3.11"
    "electron"
  ];
 
}
```
2. Rebuild
`sudo nixos-rebuild switch`

3. See it fail
```
 error: Package ‘electron-28.3.3’ in /nix/store/xfpiyfgf6y30fxk5ngv0cjn474qfr3sj-source/pkgs/development/tools/electron/binary/generic.nix:36 is marked as insecure, refusing to evaluate.


       Known issues:
        - Electron version 28.3.3 is EOL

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

### Expected behavior
The permitted insecure package should be accepted and the system should be built

### Workaround
You can still install by allowing insecure packages without limits (in my case as a flake) with
`sudo NIXPKGS_ALLOW_INSECURE=1  nixos-rebuild switch --flake . --impure`
however this is not ideal because obviously you don't have control anymore about what packages you still allow

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321540
