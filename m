From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add `networking.machineId`
Date: Thu, 14 Mar 2024 21:08:00 +0000
Message-ID: <286140.rc1525490527@nixpkgs.nixlore.dev>
In-Reply-To: <286140.patch.be909cf5e82a@nixpkgs.nixlore.dev>
References: <286140@nixpkgs.nixlore.dev> <286140.patch.be909cf5e82a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286140#discussion_r1525490527
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1417,8 +1446,10 @@ in
>        serviceConfig.Type = "oneshot";
>      };
>  
> -    environment.etc.hostid = mkIf (cfg.hostId != null) { source = hostidFile; };
> -    boot.initrd.systemd.contents."/etc/hostid" = mkIf (cfg.hostId != null) { source = hostidFile; };
> +    environment.etc.hostid = mkIf (cfg.hostId != null || cfg.machineId != null) { source = hostidFile; };
> +    boot.initrd.systemd.contents."/etc/hostid" = mkIf (cfg.hostId != null || cfg.machineId != null) { source = hostidFile; };

These should be able to just check `cfg.hostId`, since it's getting set based on `machineId` in its default.
