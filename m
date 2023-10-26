From: "Kaisia-Estrel" <Kaisia-Estrel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma5 (Wayland) not working when combined with SDDM and ZSH
Date: Thu, 26 Oct 2023 13:20:22 +0000
Message-ID: <263590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263590
X-GitHub-Login: Kaisia-Estrel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes `Plasma5 (Wayland)` to suddenly close shortly after opening. 

This issue doesn't happen when:
- Using a different display manager
- opening `Plasma (X11)`
- Using a non-zsh shell

It also does not persist for other wayland WMs/DEs
### Steps to Reproduce

Enable the following:

```nix
services.xserver.enable = true;
services.xserver.displayManager.sddm.enable = true;
services.xserver.desktopManager.plasma5.enable = true;

user.users.${user}.shell = pkgs.zsh;
programs.zsh.enable = true;
```

`pkgs` defined as the following in `flake.nix`
```nix
inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-23.05";

outputs = {nixpkgs, ...}: 
  let pkgs = import nixpkgs { system = "x86_64-linux"; };
  in {...}
```

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.59, NixOS, 23.05 (Stoat), 23.05.20231022.b3ddf96`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263590
