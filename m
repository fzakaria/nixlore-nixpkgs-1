From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kernel: Expose the unpatched kernel
Date: Thu, 11 Apr 2024 12:21:12 +0000
Message-ID: <299736.rc1560937876@nixpkgs.nixlore.dev>
In-Reply-To: <299736.rc1559199854@nixpkgs.nixlore.dev>
References: <299736@nixpkgs.nixlore.dev> <299736.rc1559199854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299736#discussion_r1560937876
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -46,6 +46,9 @@ in
>            kernelPatches = (originalArgs.kernelPatches or []) ++ kernelPatches;
>            features = lib.recursiveUpdate super.kernel.features features;
>          });
> +        # Allows kernel patches to refer to the kernel version without introducing
> +        # an infinite recursion.
> +        _unpatchedKernel = super.kernel;

The goal was to differentiate between this attribute and actual kernel modules but I see how that will be confusing in the future.
