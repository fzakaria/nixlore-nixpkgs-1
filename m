From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Fri, 02 Aug 2024 13:23:34 +0000
Message-ID: <330917.rc1701844944@nixpkgs.nixlore.dev>
In-Reply-To: <330917.patch.215f790d4be7@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev> <330917.patch.215f790d4be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#discussion_r1701844944
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/cachyos-kernels.nix b/pkgs/os-specific/linux/kernel/cachyos-kernels.nix
> @@ -0,0 +1,312 @@
> [...]
> +
> +      USER_NS = yes;
> +
> +      # Arch Linux RCU config
> +      TREE_RCU = yes;
> +      PREEMPT_RCU = yes;
> +      RCU_EXPERT = yes;
> +      TREE_SRCU = yes;

TREE_SRCU is default if !TINY_SRCU, TINY_SRCU is default if TINY_RCU, and TINY_RCU is default if !PREEMPT_RCU and !SMP. We have SMP AND PREEMPT_RCU, so this is not needed.
