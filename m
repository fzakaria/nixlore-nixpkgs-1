From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: multiple outputs for kernel targets
Date: Wed, 10 Jul 2024 13:47:44 +0000
Message-ID: <324419.rc1672302622@nixpkgs.nixlore.dev>
In-Reply-To: <324419.patch.3dccb26e6cc0@nixpkgs.nixlore.dev>
References: <324419@nixpkgs.nixlore.dev> <324419.patch.3dccb26e6cc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324419#discussion_r1672302622
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -70,6 +79,12 @@ lib.makeOverridable ({ # The kernel source tarball.
> [...]
>  , autoModules ? stdenv.hostPlatform.linux-kernel.autoModules
>  , preferBuiltin ? stdenv.hostPlatform.linux-kernel.preferBuiltin or false
> +, kernelTargets ?
> +    if stdenv.hostPlatform.isAarch64 then
> +      ["Image" "vmlinuz.efi"]
> +    else
> +      [stdenv.hostPlatform.linux-kernel.target]
> +, installTargets ? lib.unique (map (target: defaultMapKernelToInstallTargets.${target} or "install") kernelTargets)

I'm not sure how valuable it is to have a separate argument for `installTargets`, as I can't imagine a scenario where the `kernelTargets` passed wouldn't be directly correlated to `installTargets`. My understanding is the linux makefiles accept the kernel image targets as make targets already (e.g. `make bzImage` works directly, so something like `make Image vmlinuz.efi` should work as well)
