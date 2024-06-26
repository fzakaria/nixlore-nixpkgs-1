From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia-container-toolkit: only mount existing paths in the host
Date: Wed, 26 Jun 2024 09:44:47 +0000
Message-ID: <319772.rc1654484318@nixpkgs.nixlore.dev>
In-Reply-To: <319772.rc1653787113@nixpkgs.nixlore.dev>
References: <319772@nixpkgs.nixlore.dev> <319772.rc1653787113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319772#discussion_r1654484318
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

Yes but more importantly the machine running `nixos-rebuild` (and doing the evaluation) is not necessarily the one on which you deploy the built system (`nixos-rebuild ... --target-host ...`), and things may change between eval time and deployment time.

TLDR: You do need to do the filtering at runtime, in a script similar to have you run jq
