From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Fri, 02 Aug 2024 13:16:07 +0000
Message-ID: <330917.rc1701835779@nixpkgs.nixlore.dev>
In-Reply-To: <330917.patch.215f790d4be7@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev> <330917.patch.215f790d4be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#discussion_r1701835779
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/cachyos-kernels.nix b/pkgs/os-specific/linux/kernel/cachyos-kernels.nix
> @@ -0,0 +1,311 @@
> [...]
> +      FORCE_TASKS_TRACE_RCU = unset;
> +      TASKS_TRACE_RCU = yes;
> +      RCU_STALL_COMMON = yes;
> +      RCU_NEED_SEGCBLIST = yes;
> +      RCU_FANOUT = freeform "64";
> +      RCU_FANOUT_LEAF = freeform "16";
> +      RCU_BOOST = yes;
> +      RCU_BOOST_DELAY = freeform "500";

Boost delay 500 is also just a Linux default: https://github.com/torvalds/linux/blob/0c3836482481200ead7b416ca80c68a29cfdaabd/kernel/rcu/Kconfig#L215
