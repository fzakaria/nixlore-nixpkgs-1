From: "AlexChalk" <AlexChalk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Blueman 2.4.1 can't connect
Date: Tue, 14 May 2024 14:30:02 +0000
Message-ID: <311674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311674
X-GitHub-Login: AlexChalk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since blueman 2.4.1, I've been unable to connect to bluetooth devices. When I open the blueman GUI, bluetooth displays as disabled, and when I click the toggle to enable, it moves itself back to 'disabled'.

### Steps To Reproduce
Steps to reproduce the behavior:
Using https://nixos.org/channels/nixos-unstable:
```
  hardware.bluetooth.enable = true;
  services.blueman.enable = true;
```
`sudo nixos-rebuild switch`
Try and connect to a previously paired device using blueman GUI.

### Expected behavior
Bluetooth connections should be possible.

### Additional context
Current workaround:
```
  nixpkgs.config.packageOverrides = pkgs: {
    blueman = pkgs.blueman.overrideAttrs (oldAttrs: rec {
      src = pkgs.fetchurl {
        url = "https://github.com/blueman-project/blueman/releases/download/2.3.5/blueman-2.3.5.tar.xz";
        sha256 = "sha256-stIa/fd6Bs2G2vVAJAb30qU0WYF+KeC+vEkR1PDc/aE=";
      };
    });
  };
```

### Notify maintainers

@abbradar 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30, NixOS, 24.05 (Uakari), 24.05pre624623.062ca2a9370a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos, nixos-hardware, nixos-stable-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311674
