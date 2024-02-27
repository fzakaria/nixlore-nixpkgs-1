From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cdi.dynamic.nvidia: expose driverLink
Date: Tue, 27 Feb 2024 12:56:49 +0000
Message-ID: <291828.rc1504185164@nixpkgs.nixlore.dev>
In-Reply-To: <291828.patch.2a63db4e6f25@nixpkgs.nixlore.dev>
References: <291828@nixpkgs.nixlore.dev> <291828.patch.2a63db4e6f25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291828#discussion_r1504185164
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit-cdi-generator/cdi-generate.nix b/nixos/modules/services/hardware/nvidia-container-toolkit-cdi-generator/cdi-generate.nix
> @@ -1,37 +1,58 @@
> [...]
> +    { hostPath = "${lib.getLib glibc}/lib";
> +      containerPath = "${lib.getLib glibc}/lib"; }
> +
> +    # FIXME: use closureinfo
> +    {
> +      hostPath = addDriverRunpath.driverLink;
> +      containerPath = addDriverRunpath.driverLink;
> +    }

This only contains the symlinks, naturally. We need `closureinfo` to enumerate all their targets and their dependencies. Right now they are mounted "accidentally" as `${nvidia-driver}/lib`
