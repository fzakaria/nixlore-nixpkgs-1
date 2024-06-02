From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/proxmox-lxc: fix console access
Date: Sun, 02 Jun 2024 22:10:44 +0000
Message-ID: <307163.rc1623661005@nixpkgs.nixlore.dev>
In-Reply-To: <307163.patch.37ee764fc9a5@nixpkgs.nixlore.dev>
References: <307163@nixpkgs.nixlore.dev> <307163.patch.37ee764fc9a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307163#discussion_r1623661005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/proxmox-lxc.nix b/nixos/modules/virtualisation/proxmox-lxc.nix
> @@ -68,8 +70,11 @@ with lib;
>          startWhenNeeded = mkDefault true;
>        };
>  
> -      systemd.mounts = mkIf (!cfg.privileged)
> -        [{ where = "/sys/kernel/debug"; enable = false; }];
> +      systemd = {
> +        mounts = mkIf (!cfg.privileged)
> +          [{ where = "/sys/kernel/debug"; enable = false; }];

```suggestion
        mounts = mkIf (!cfg.privileged) [{
          enable = false;
          where = "/sys/kernel/debug";
        }];
```
