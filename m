From: "vendion" <vendion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam crashes at start
Date: Tue, 01 Oct 2024 13:36:19 +0000
Message-ID: <345706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345706
X-GitHub-Login: vendion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After installing steam, it crashes when I try to launch it. Sometimes the crash happens when it is pulling the needed updates, other times it crashes when trying to login.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `programs.steam.enable = true;`
2. Launch Steam
3. Profit?

### Expected behavior
Steam to reliably launch allowing me to play games.

### Additional context

Output captured by strace when trying to launch steam.

[steam.txt](https://github.com/user-attachments/files/17210317/steam.txt)

My current steam related settings:

```nix
{ pkgs, ... }:
{
  hardware.graphics.enable32Bit = true;
  programs = {
    steam = {
      enable = true;
      package = pkgs.steam.override {
        extraLibraries =
          p: with p; [
            (lib.getLib networkmanager)
          ];
      };
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
    };
  };
}
```

Attempted workarounds tried from another ticket:

Workarounds I tried:
1. Launching steam with `steam -vgui`
2. Launching steam with `steam --reset`
3. Removing `$HOME/.cache/nvidia/GLCache` directory, then launching steam.
4. Launching steam with `steam -no-cef-sandbox`
5. Overriding the steam package as suggested in https://github.com/NixOS/nixpkgs/issues/238101#issuecomment-1627838797

### Notify maintainers
@jagajaga
@aidalgol

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
vendion on vili ~ took 65ms
➜ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/91d27rjqlhkzx7mhzxrir1jcr40nyc7p-stdenv-linux
copying path '/nix/store/91d27rjqlhkzx7mhzxrir1jcr40nyc7p-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.11-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20240929.06cf0e1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/r2hk87rfvc5fpfbl2bj64a3x7mcq9f6c-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345706
