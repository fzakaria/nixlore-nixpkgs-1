From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lkrg: 0.9.5 -> 0.9.9
Date: Wed, 18 Dec 2024 19:10:49 +0000
Message-ID: <361465.rc1890715790@nixpkgs.nixlore.dev>
In-Reply-To: <361465.rc1890704384@nixpkgs.nixlore.dev>
References: <361465@nixpkgs.nixlore.dev> <361465.rc1890704384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361465#discussion_r1890715790
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lkrg/default.nix b/pkgs/os-specific/linux/lkrg/default.nix
> @@ -1,25 +1,25 @@
> [...]
> +  fetchFromGitHub,
> +  kernel,
> +}:
>  let
> -  isKernelRT = (kernel.structuredExtraConfig ? PREEMPT_RT) && (kernel.structuredExtraConfig.PREEMPT_RT == lib.kernel.yes);
> +  isKernelRT =
> +    (kernel.structuredExtraConfig ? PREEMPT_RT)
> +    && (kernel.structuredExtraConfig.PREEMPT_RT == lib.kernel.yes);

As in, `linuxManualConfig` doesn't even generate `structureExtraConfig`. There, this may live in `kernel.config.CONFIG_PREEMPT_RT`.
