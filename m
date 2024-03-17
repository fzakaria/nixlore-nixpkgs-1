From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CDI: Add `mount-nvidia-binaries` and `mount-nvidia-docker-1-directories` options
Date: Sun, 17 Mar 2024 23:08:47 +0000
Message-ID: <290979.rc1527637349@nixpkgs.nixlore.dev>
In-Reply-To: <290979.rc1527625640@nixpkgs.nixlore.dev>
References: <290979@nixpkgs.nixlore.dev> <290979.rc1527625640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290979#discussion_r1527637349
X-GitHub-Login: ereslibre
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

> Offtopic: I'm still wondering if cdi.static and cdi.dynamic could have been cdi.nvidia-container-toolkit.settings and cdi.nvidia-container-toolkit respectively.

- `cdi.static` gives the generic ability to configure CDI for generic devices in a manual fashion, just making sure by the type system that what they provide is a valid syntactic JSON.

- `cdi.dynamic` is a bit the "counterpart", where providers (only nvidia for now) provide you with the generic ability to configure at runtime based on the vendor detected hardware.

`cdi.static` has nothing to do with `nvidia-container-toolkit` necessarily, so I would keep them separate.

Also, having `cdi.nvidia-container-toolkit` directly could be an option, but given there is a very good split on the CDI spec of static/dynamic and their relationship (priority dynamic > static), I thought it was a good strategy to map them in that way in our options.
