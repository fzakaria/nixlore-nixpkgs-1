From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CDI: Add `mount-nvidia-binaries` and `mount-nvidia-docker-1-directories` options
Date: Sun, 17 Mar 2024 23:45:03 +0000
Message-ID: <290979.rc1527644976@nixpkgs.nixlore.dev>
In-Reply-To: <290979.rc1527625640@nixpkgs.nixlore.dev>
References: <290979@nixpkgs.nixlore.dev> <290979.rc1527625640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290979#discussion_r1527644976
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -29,12 +29,30 @@ in
> [...]
> +          '';
> +        };
> +
> +        mount-nvidia-binaries = mkOption {
> +          default = true;
> +          type = types.bool;
> +          description = lib.mdDoc ''
> +            Mount binaries nvidia-smi, nvidia-cuda-mps-control, nvidia-cuda-mps-server, nvidia-debugdump, nvidia-powerd and nvidia-ctk on containers.

This is why I was suggesting that maybe we should remove `cdi.dynamic.nvidia` and keep `services.nvidia-ctk`(?):

```
options.virtualisation.containers.cdi = mkOption { type = attrsOf (submodule { options.containerEdits.env = mkOption { type = attrsOf str; }; ... }); ... } # Literally mirroring the full CDI spec, because we can
options.services.nvidia-container-toolkit.enable = ...
options.services.nvidia-container-toolkit.mount-usr-local-bin = ...
options.services.nvidia-container-toolkit.mount-usr-lib = ...
config = mkMerge [
  (mkIf config.services.nvidia-ctk.enable {
    # Corresponds to /run/cdi/nvidia-container-toolkit.json
    virtualisation.containers.cdi.nvidia-container-toolkit.containerEdits.mounts = ...
  })
]
```

etc
