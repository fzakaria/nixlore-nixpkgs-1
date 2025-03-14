From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Fri, 14 Mar 2025 19:39:52 +0000
Message-ID: <380731.rc1996175993@nixpkgs.nixlore.dev>
In-Reply-To: <380731.rc1996125816@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.rc1996125816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r1996175993
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -0,0 +1,89 @@
> [...]
> +        File path containing environment variables for configuring the beszel-agent service in the format of an EnvironmentFile. See {manpage}`systemd.exec(5)`.
> +      '';
> +    };
> +    extraPath = lib.mkOption {
> +      type = lib.types.listOf lib.types.package;
> +      default = [ ];
> +      description = ''
> +        Extra packages to add to beszel path (such as nvidia-smi or rocm-smi).

Thats one way, check if `amdgpu` or `nvidia` are inside `config.services.xserver.videoDrivers`, and add the appropriate package. Example:
```nix
path = lib.optionals (builtins.elem "nvidia" config.services.xserver.videoDrivers) [ (lib.getBin config.hardware.nvidia.package) ] ++ cfg.extraPath;
```

The other option is to add the `/run/current-system/sw` path to `path`:
```nix
path = [ "/run/current-system/sw" ] ++ cfg.extraPath;
```
But I am not sure if this is desired, even tho it worked in my previous setup...
