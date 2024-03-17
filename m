From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CDI: Add `mount-nvidia-binaries` and `mount-nvidia-docker-1-directories` options
Date: Sun, 17 Mar 2024 23:33:22 +0000
Message-ID: <290979.rc1527642515@nixpkgs.nixlore.dev>
In-Reply-To: <290979.rc1527625640@nixpkgs.nixlore.dev>
References: <290979@nixpkgs.nixlore.dev> <290979.rc1527625640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290979#discussion_r1527642515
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

> cdi.static gives the generic ability to configure
> cdi.dynamic is a bit the "counterpart",
> cdi.static has nothing to do with nvidia-container-toolkit necessarily, so I would keep them separate.

Yes, you had explained the logic in the original PR. However, we do implicitly maintain both "static" and "dynamic" options for `/run/cdi/nvidia-container-toolkit.json`: all of our `mounts` are currently computed statically (although we really should wrap them into a build with `exportReferencesGraph`), but we also do run `nvidia-ctk cdi generate` which is dynamic. And we still have to take care of merging the dynamic part with the static overrides (currently via `jq`).

I'd rather there were exactly one root option for `/run/cdi/nvidia-container-toolkit.json` (e.g. `cdi.nvidia-container-toolkit`). It is only logical to describe the static part in the style of RFC 42 ("structural `settings`"). The dynamic part then consists of running arbitrary hooks (`nvidia-ctk cdi generate`), possibly expanding the static configuration (e.g. when `mounts` contain store paths they need to be passed through the `exportReferencesGraph`), and finally merging the two
