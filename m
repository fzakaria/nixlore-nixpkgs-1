From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CDI: Add `mount-nvidia-binaries` and `mount-nvidia-docker-1-directories` options
Date: Sun, 17 Mar 2024 22:56:13 +0000
Message-ID: <290979.rc1527634245@nixpkgs.nixlore.dev>
In-Reply-To: <290979.rc1527625640@nixpkgs.nixlore.dev>
References: <290979@nixpkgs.nixlore.dev> <290979.rc1527625640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290979#discussion_r1527634245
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

> Unfortunately we cannot do that. You can set or override envvars, but cannot extend an existing one. It's not possible to do PATH=something-new:$PATH so to say on the OCI hook.

That's alright, we have the module system at our disposal to take care of the merging sematnics. And then our script can also graciously handle the potential values `nvidia-ctk` could have set before.
