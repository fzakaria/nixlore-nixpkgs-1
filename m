From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openmoji-15.0.0 openmoji-color 1.5hr build time
Date: Thu, 21 Mar 2024 08:00:54 +0000
Message-ID: <297644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297644
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

I did nix flake update on unstable, with openmoji-color installed like so
```nix
  fonts.packages = with pkgs; [
    openmoji-color
    noto-fonts-emoji
    (nerdfonts.override { fonts = [ "FiraMono" "Go-Mono" ]; })
  ];
  fonts.fontconfig = {
    enable = true;
    defaultFonts = {
      serif = [ "GoMono Nerd Font Mono" ];
      sansSerif = [ "FiraCode Nerd Font Mono" ];
      monospace = [ "FiraCode Nerd Font Mono" ];
      emoji = [ "OpenMoji Color" "OpenMoji" "Noto Color Emoji" ];
    };
  };
  fonts.fontDir.enable = true;
```
It then took 1.5 hours to build.

Apparently the hydra build failed, and Im being informed that this is why it took so long and that I should make a bug report.

https://hydra.nixos.org/build/253540596

### Steps To Reproduce
Steps to reproduce the behavior:
1. ...
be on nixpkgs-unstable
2. ...
install openmoji-color like above in a nixos module
3. ...
nix flake update, then rebuild.

### Expected behavior
A clear and concise description of what you expected to happen.

I expected it to take the same, short amount of time it usually does to install openmoji. It does not normally take 1.5hrs to build it, in fact usually I can install my ENTIRE config from scratch in 30 mins.

### Additional context
Add any other context about the problem here.

https://www.reddit.com/r/NixOS/comments/1bjv7zg/openmoji_has_been_building_for_45_mins_when_does/

### Notify maintainers

@999eagle @fgaz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.1, NixOS, 24.05 (Uakari), 24.05.20240319.7872526`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/bv68i4l7g6s5sixxm0c9lcjdxhlkg0n5-source`
```
my config

https://github.com/BirdeeHub/birdeeSystems

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297644
