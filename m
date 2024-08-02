From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Fri, 02 Aug 2024 13:10:51 +0000
Message-ID: <330917.rc1701829391@nixpkgs.nixlore.dev>
In-Reply-To: <330917.patch.215f790d4be7@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev> <330917.patch.215f790d4be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#discussion_r1701829391
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/cachyos-kernels.nix b/pkgs/os-specific/linux/kernel/cachyos-kernels.nix
> @@ -0,0 +1,311 @@
> [...]
> +      RCU_BOOST_DELAY = freeform "500";
> +      RCU_EXP_KTHREAD = unset;
> +      RCU_NOCB_CPU = yes;
> +      RCU_NOCB_CPU_DEFAULT_ALL = unset;
> +      RCU_NOCB_CPU_CB_BOOST = unset;
> +      TASKS_TRACE_RCU_READ_MB = unset;
> +      RCU_LAZY = yes;
> +      RCU_LAZY_DEFAULT_OFF = unset;

CachyOS sets `RCU_LAZY_DEFAULT_OFF=y`: https://github.com/CachyOS/linux-cachyos/blob/9dbb31a8ae936730d4850af48dc892ea65876c81/linux-cachyos/config#L191
