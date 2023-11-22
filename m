From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Support setting machineId
Date: Wed, 22 Nov 2023 08:00:12 +0000
Message-ID: <268995.rc1401642869@nixpkgs.nixlore.dev>
In-Reply-To: <268995.patch.9ac50e1c12c5@nixpkgs.nixlore.dev>
References: <268995@nixpkgs.nixlore.dev> <268995.patch.9ac50e1c12c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268995#discussion_r1401642869
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -629,7 +639,10 @@ in
>      # https://github.com/systemd/systemd/pull/12226
>      boot.kernel.sysctl."kernel.pid_max" = mkIf pkgs.stdenv.is64bit (lib.mkDefault 4194304);
>  
> -    boot.kernelParams = optional (!cfg.enableUnifiedCgroupHierarchy) "systemd.unified_cgroup_hierarchy=0";
> +    boot.kernelParams = lib.foldr (a: b: a ++ b) [] [
> +      (optional (cfg.machineId != null) "systemd.machine_id=${cfg.machineId}")
> +      (optional (!cfg.enableUnifiedCgroupHierarchy) "systemd.unified_cgroup_hierarchy=0")
> +    ];

Nitpick. My brain and nix processes this code much faster (also less parentheses):

```suggestion
    boot.kernelParams = optional (cfg.machineId != null) "systemd.machine_id=${cfg.machineId}"
      ++ optional (!cfg.enableUnifiedCgroupHierarchy) "systemd.unified_cgroup_hierarchy=0";
```
