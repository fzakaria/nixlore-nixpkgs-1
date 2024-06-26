From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia-container-toolkit: only mount existing paths in the host
Date: Wed, 26 Jun 2024 00:51:26 +0000
Message-ID: <319772.rc1653787113@nixpkgs.nixlore.dev>
In-Reply-To: <319772.patch.2b883410d4a3@nixpkgs.nixlore.dev>
References: <319772@nixpkgs.nixlore.dev> <319772.patch.2b883410d4a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319772#discussion_r1653787113
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix
> @@ -13,10 +13,10 @@
> [...]
>    };
>    jqAddMountExpression = ".containerEdits.mounts[.containerEdits.mounts | length] |= . +";
> -  allJqMounts = lib.concatMap
> +  existingJqMounts = lib.concatMap
>      (mount:
>        ["${lib.getExe jq} '${jqAddMountExpression} ${builtins.toJSON (mkMount mount)}'"])
> -    mounts;
> +    (builtins.filter (mount: builtins.pathExists mount.hostPath) mounts);

Are you sure you want `builtins.pathExists` at eval time and the eval machine, rather than at runtime at the host machine? 🙃
