From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Fri, 02 Aug 2024 13:27:21 +0000
Message-ID: <330917.rc1701849551@nixpkgs.nixlore.dev>
In-Reply-To: <330917.patch.215f790d4be7@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev> <330917.patch.215f790d4be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#discussion_r1701849551
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/cachyos-kernels.nix b/pkgs/os-specific/linux/kernel/cachyos-kernels.nix
> @@ -0,0 +1,312 @@
> [...]
> +      TASKS_TRACE_RCU = yes;
> +      RCU_STALL_COMMON = yes;
> +      RCU_NEED_SEGCBLIST = yes;
> +      RCU_FANOUT = freeform "64";
> +      RCU_FANOUT_LEAF = freeform "16";
> +      RCU_BOOST = yes;
> +      RCU_BOOST_DELAY = freeform "500";
> +      RCU_EXP_KTHREAD = unset;

`RCU_EXP_KTHREAD` is on if  `!PREEMPT_RT && NR_CPUS <= 32`. This is not a RT kernel, but NR_CPUS is larger than 32, so it will be off anyways.
