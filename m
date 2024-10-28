From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: enable options needed to use sched-ext schedulers
Date: Mon, 28 Oct 2024 20:51:39 +0000
Message-ID: <351977.rc1819746113@nixpkgs.nixlore.dev>
In-Reply-To: <351977.rc1819730070@nixpkgs.nixlore.dev>
References: <351977@nixpkgs.nixlore.dev> <351977.rc1819730070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351977#discussion_r1819746113
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -224,6 +224,17 @@ let
> [...]
>  
> +    # All of these need to be enabled to support sched-ext
> +    sched-ext = {
> +      BPF = whenAtLeast "6.12" yes;
> +      BPF_SYSCALL = yes;
> +      SCHED_CLASS_EXT = whenAtLeast "6.12" yes;
> +      BPF_JIT            = whenPlatformHasEBPFJit yes;
> +      BPF_JIT_ALWAYS_ON  = whenPlatformHasEBPFJit (whenAtLeast "6.12" yes); # whenPlatformHasEBPFJit yes; # see https://github.com/NixOS/nixpkgs/issues/79304

I would like to see stronger justification than "the kernel docs say to enable it for this one feature". `CONFIG_SCHED_CLASS_EXT` does not actually depend on it, and enabling it comes with performance and security implications.
