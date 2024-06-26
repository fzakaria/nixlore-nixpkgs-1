From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia-container-toolkit: only mount existing paths in the host
Date: Wed, 26 Jun 2024 06:32:25 +0000
Message-ID: <319772.rc1654203774@nixpkgs.nixlore.dev>
In-Reply-To: <319772.rc1653787113@nixpkgs.nixlore.dev>
References: <319772@nixpkgs.nixlore.dev> <319772.rc1653787113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319772#discussion_r1654203774
X-GitHub-Login: ereslibre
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

That's actually a good point. Since we cannot presume that the user will provide mounts through nix paths, they could do:

```nix
hardware.nvidia-container-toolkit.mounts =
  [
    ...
    { hostPath = "/some/path"; containerPath = "/some/path"; }
    ...
  ];
```

We cannot ensure that this will available in runtime at the nix store, so we want to perform this check on runtime, you are right. Let me check.
