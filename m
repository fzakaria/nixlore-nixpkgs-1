From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxmox-lxc: allow importing module without activation
Date: Thu, 16 Nov 2023 14:09:51 +0000
Message-ID: <267764.c1814505926@nixpkgs.nixlore.dev>
In-Reply-To: <267764@nixpkgs.nixlore.dev>
References: <267764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267764#issuecomment-1814505926
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This behavior is intentional. This module is modeled similar to the [ec2 module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/amazon-image.nix) and other target-specific modules, and is not meant to be imported by default. Instead of adding an enable option to this module, I recommend adding an option to your own shared base config module. Something like:
```nix
{config, lib, modulesPath, ...}
{
  options.myCustomNamespace.isLXC = lib.mkEnableOption "PVE LXC module"
  imports = [
    # your other imports
  ] ++ lib.optionals config.myCustomNamespace.isLXC [
    "${modulesPath}/virtualisation/proxmox-lxc.nix"
  ];
}
```
