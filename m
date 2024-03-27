From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add `networking.machineId`
Date: Wed, 27 Mar 2024 14:00:13 +0000
Message-ID: <286140.rc1541176212@nixpkgs.nixlore.dev>
In-Reply-To: <286140.patch.be909cf5e82a@nixpkgs.nixlore.dev>
References: <286140@nixpkgs.nixlore.dev> <286140.patch.be909cf5e82a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286140#discussion_r1541176212
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1419,6 +1448,8 @@ in
>  
>      environment.etc.hostid = mkIf (cfg.hostId != null) { source = hostidFile; };
>      boot.initrd.systemd.contents."/etc/hostid" = mkIf (cfg.hostId != null) { source = hostidFile; };
> +    environment.etc.machine-id = mkIf (cfg.machineId != null) { text = cfg.machineId; };
> +    boot.initrd.systemd.contents."/etc/machine-id" = mkIf (cfg.machineId != null) { text = cfg.machineId; };

The ID must be newline-terminated
```suggestion
    environment.etc.machine-id = mkIf (cfg.machineId != null) { text = cfg.machineId + "\n"; };
    boot.initrd.systemd.contents."/etc/machine-id" = mkIf (cfg.machineId != null) { text = cfg.machineId + "\n"; };
```
