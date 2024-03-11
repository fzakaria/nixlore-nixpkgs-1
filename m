From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nh: init
Date: Mon, 11 Mar 2024 08:42:38 +0000
Message-ID: <294923.rc1519325946@nixpkgs.nixlore.dev>
In-Reply-To: <294923.patch.1d84c76f5c4f@nixpkgs.nixlore.dev>
References: <294923@nixpkgs.nixlore.dev> <294923.patch.1d84c76f5c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294923#discussion_r1519325946
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
> @@ -0,0 +1,93 @@
> [...]
> +        FLAKE = config.programs.nh.flake;
> +      };
> +    };
> +
> +    systemd = lib.mkIf config.programs.nh.clean.enable {
> +      services.nh-clean = {
> +        description = "Nh clean";
> +        script = "exec ${config.nh.package}/bin/nh clean all ${config.nh.clean.extraArgs}";

```suggestion
        script = "exec ${lib.getExe config.nh.package} clean all ${config.nh.clean.extraArgs}";
```
