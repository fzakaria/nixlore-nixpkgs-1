From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Fri, 14 Mar 2025 19:00:14 +0000
Message-ID: <380731.rc1996125816@nixpkgs.nixlore.dev>
In-Reply-To: <380731.patch.f5d45f349977@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.patch.f5d45f349977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r1996125816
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

Maybe give an example how to add nvidia-smi and rocm-smi. Before starting to use this service implementation, I added `/run/current-system/sw` to extra-path (which worked). Now I had to provide a package/derivation?, so I had to add the following item to the list
```nix
(lib.getBin config.boot.kernelPackages.nvidiaPackages.stable)
# or more general
(lib.getBin config.hardware.nvidia.package)
```
