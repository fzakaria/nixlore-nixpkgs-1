From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Open vSwitch: System will boot without network if the main port is added as a bridge member
Date: Sun, 06 Oct 2024 11:00:47 +0000
Message-ID: <346857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346857
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If the default scripted networking is used and the main outside-facing port is added as a bridge member, with the bridge owning a manually set IP (and gateway+DNS), then the system will boot without network, or more specifically, boot with network interface `DOWN`, and the bridge is not created.

This can be reproduced, maybe regardless of the type of the Ethernet adapter, or the vendor of it. I reproduced it with an on-board i219, a Mellanox Connect-X3 PCIe card, and an Intel 82599 x520 PCIe card.

This cannot be reproduced with systemd-networkd. Just scripted networking.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Do a normal installation of NixOS with the configuration `nixos-generate-config` would give, plus:
  ```nix
  networking.interfaces."mybridge" = {
    ipv4 = {
      addresses = [ 
        {
          address = "192.168.0.102";
          prefixLength = 24;
        }
      ];
      routes = [
        {
          address = "0.0.0.0";
          prefixLength = 0;
          via = "192.168.0.1";
        }
      ];
    };
  };

  environment.etc."resolv.conf".text = "nameserver 192.168.0.1";

  virtualisation.vswitch = {
    enable = true;
    resetOnStart = true;
  };

  networking.vswitches.mybridge = {
    interfaces = {
      eno1 = {};
    };
  };
  ```

### Expected behavior
The system boots with `eno1` (as in my example case) `UP` and is added as a bridge member of `mybridge`, with IP address set and online.

### Screenshots
![snapshot-1](https://github.com/user-attachments/assets/ac73e844-dcfc-474c-8367-52056beb33c3)

### Additional context
The important and mysterious part of the issue is, that if I build the system without setting `resolv.conf`, which leaves `networking.resolvconf.enable` on given its [default value](https://github.com/NixOS/nixpkgs/blob/6e6b3dd395c3b1eb9be9f2d096383a8d05add030/nixos/modules/config/resolvconf.nix#L51), then **this issue will disappear or not reproducible**, resulting in a system that everything works except DNS resolving ability being broken.

```diff
     };
   };

-  environment.etc."resolv.conf".text = "nameserver 192.168.0.1";
-
   virtualisation.vswitch = {
     enable = true;
     resetOnStart = true;
   };
```

I wouldn't catch this at all if I remembered to set DNS together with the gateway the first time I tried. I assumed that the existence of the `resolvconf` service might briefly touch the interface, before the Open vSwitch module "think" there is nothing to add. 

Without setting `resolv.conf`, I can see this briefly during boot.

![IMAGE 2024-10-06 18:51:05](https://github.com/user-attachments/assets/c01a706f-afa9-4786-a207-43480dc7bb6e)

Also, without `resetOnStart = true;` this issue is still reproducible. 

### Notify maintainers

@netixx @adamcstephens @kmcopper 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.53, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346857
