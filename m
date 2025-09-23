From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Tue, 23 Sep 2025 13:05:15 +0000
Message-ID: <380731.rc2372267768@nixpkgs.nixlore.dev>
In-Reply-To: <380731.patch.f5d45f349977@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.patch.f5d45f349977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r2372267768
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network-online.target" ];
> +      after = [ "network-online.target" ];
> +
> +      environment = cfg.environment;
> +      path =
> +        cfg.extraPath

The new version `0.12.10` has [support for intel GPUs](https://beszel.dev/guide/gpu#intel-gpus) now. Maybe adding a check for intel or modesetting would be appropriate and install the `intel_gpu_top` package.
This should be enough:
```nix
        ++ lib.optionals ((builtins.elem "intel" config.services.xserver.videoDrivers) or (builtins.elem "modesetting" config.services.xserver.videoDrivers)) [
          (lib.getBin pkgs.intel-gpu-tools)
        ]
```
