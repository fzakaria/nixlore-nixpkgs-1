From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Mon, 29 Jul 2024 20:35:47 +0000
Message-ID: <330917.rc1695847484@nixpkgs.nixlore.dev>
In-Reply-To: <330917.patch.215f790d4be7@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev> <330917.patch.215f790d4be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#discussion_r1695847484
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/cachyos-kernels.nix b/pkgs/os-specific/linux/kernel/cachyos-kernels.nix
> @@ -0,0 +1,155 @@
> [...]
> +      NO_HZ_IDLE = null;
> +      CONTEXT_TRACKING_FORCE = null;
> +      NO_HZ_FULL_NODEF = yes;
> +      NO_HZ_FULL = yes;
> +      NO_HZ = yes;
> +      NO_HZ_COMMON = yes;
> +      CONTEXT_TRACKING = yes;
> +

The cachy kernel has some RCU subsystem tweaks. They're mostly the same as in the Zen kernel which is already in nixpkgs, so you can just copy those. The only difference is that cachy unsets `RCU_NOCB_CBU_{DEFAULT_ALL, CB_BOOST}` and enables `RCU_LAZY_DEFAULT_OFF`.

```suggestion

      # RCU
      TREE_RCU = yes;
      PREEMPT_RCU = yes;
      RCU_EXPERT = yes;
      TREE_SRCU = yes;
      TASKS_RCU_GENERIC = yes;
      TASKS_RCU = yes;
      TASKS_RUDE_RCU = yes;
      TASKS_TRACE_RCU = yes;
      RCU_STALL_COMMON = yes;
      RCU_NEED_SEGCBLIST = yes;
      RCU_FANOUT = freeform "64";
      RCU_FANOUT_LEAF = freeform "16";
      RCU_BOOST = yes;
      RCU_BOOST_DELAY = option (freeform "500");
      RCU_NOCB_CPU = yes;
      RCU_LAZY = yes;
      RCU_DOUBLE_CHECK_CB_TIME = yes;
      RCU_NOCB_CPU_DEFAULT_ALL = unset;
      RCU_NOCB_CPU_CB_BOOST = unset;
      RCU_LAZY_DEFAULT_OFF = yes;
```
