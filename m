From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plex: Harden plex service
Date: Sun, 12 May 2024 15:31:48 +0000
Message-ID: <293118.rc1597663498@nixpkgs.nixlore.dev>
In-Reply-To: <293118.patch.201a5ff61faa@nixpkgs.nixlore.dev>
References: <293118@nixpkgs.nixlore.dev> <293118.patch.201a5ff61faa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293118#discussion_r1597663498
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/plex.nix b/nixos/modules/services/misc/plex.nix
> @@ -133,6 +144,24 @@ in
> [...]
>          PIDFile = "${cfg.dataDir}/Plex Media Server/plexmediaserver.pid";
>          Restart = "on-failure";
> +
> +        # Hardening
> +        NoNewPrivileges = true;
> +        PrivateTmp = true;
> +        PrivateDevices = cfg.accelerationDevices == [];
> +        DeviceAllow = mkIf cfg.accelerationDevices != [] cfg.accelerationDevices;

```suggestion
        DeviceAllow = mkIf (cfg.accelerationDevices != [] && !lib.elem "*" cfg.accelerationDevices) cfg.accelerationDevices;
```
