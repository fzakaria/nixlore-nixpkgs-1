From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxmox-lxc: allow importing module without activation
Date: Thu, 16 Nov 2023 15:19:54 +0000
Message-ID: <267764.c1814666438@nixpkgs.nixlore.dev>
In-Reply-To: <267764@nixpkgs.nixlore.dev>
References: <267764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267764#issuecomment-1814666438
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The minimal example is basically what ye posted.

```nix
{ modulesPath,  config,  lib, ...}: {
  imports = [] ++ (lib.optional config.silver.lxc [
    (modulesPath + "/virtualisation/proxmox-lxc.nix")
  ]);

  options.silver.lxc = lib.mkOption {
    type = lib.types.bool;
    default = true;
    description = lib.mdDoc "Is this a Linux Container?";
  };
  config = {};
}
```

```
[silver@helios:~/nixos]$ sudo nixos-rebuild switch --flake '.#helios'
warning: Git tree '/home/silver/nixos' is dirty
error: infinite recursion encountered

       at /nix/store/v4vrwzcjk2aa9nv7l22j157l6v3dd0vn-source/lib/modules.nix:239:21:

          238|           (regularModules ++ [ internalModule ])
          239|           ({ inherit lib options config specialArgs; } // specialArgs);
             |                     ^
          240|         in mergeModules prefix (reverseList collected);
(use '--show-trace' to show detailed location information)
```

We have several servers, most running LXC and some physical.   
For teh physical ones we have teh hardware-configuration.nix that ye would expect.    
All of our machienes much have some shared config (nameservers, access control etc).  
We could duplicate the imports and config, but will lead to them being desynced.  
So the goal of this is to guard against lxc configs ever appearing on a physical server.
