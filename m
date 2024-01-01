From: "tavimori" <tavimori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ModemManager.service does not start automatically by enabling the service
Date: Mon, 01 Jan 2024 16:08:17 +0000
Message-ID: <270809.c1873384183@nixpkgs.nixlore.dev>
In-Reply-To: <270809@nixpkgs.nixlore.dev>
References: <270809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270809#issuecomment-1873384183
X-GitHub-Login: tavimori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I have the same problem, and your workaround works for me. However, I found that when adopting your workaround, the ModemManager does start but doesn't load the fccUnlockScript correctly. 

I have configured the "networking.networkmanager.fccUnlockScripts" setting accordingly. When I stop the service and manually run `ModemManager` after login into the system, I can see the fccUnlock is performed correctly. 
(Perhaps there is something wrong with the service config?)

My current config in `/etc/nixos/configuration.nix`:

```
# Enable networking
  networking.networkmanager.enable = true;
  networking.networkmanager.fccUnlockScripts = [
    {
      id = "105b:e0ab";
      path = "${pkgs.modemmanager}/share/ModemManager/fcc-unlock.available.d/105b:e0ab";
    }
  ];

  systemd.services.ModemManager = {
    enable = lib.mkForce true;
    wantedBy = [ "multi-user.target" "network.target" ];
  };
```
### Metadata

```
[root@nixos:/etc/nixos]# nix-shell -p nix-info --run "nix-info -m"
 - system: "x86_64-linux"
 - host os: Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.20231225.d02d818
 - multi-user?: yes
 - sandbox: yes
 - version: nix-env (Nix) 2.18.1
 - channels(root): "home-manager, nixos-23.11"
 - nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos
```
