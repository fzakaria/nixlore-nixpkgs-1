From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Mon, 29 Jul 2024 21:39:27 +0000
Message-ID: <330917.rc1695996671@nixpkgs.nixlore.dev>
In-Reply-To: <330917.rc1695815322@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev> <330917.rc1695815322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#discussion_r1695996671
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/cachyos-kernels.nix b/pkgs/os-specific/linux/kernel/cachyos-kernels.nix
> @@ -0,0 +1,155 @@
> [...]
> +
> +      # CPU Scheduler
> +      SCHED_CLASS_EXT = yes;
> +      SCHED_BORE = yes;
> +      MIN_BASE_SLICE_NS = 1000000;
> +
> +      # LLVM level
> +      LTO_NONE = yes;

Does it hurt to keep it? If the NixOS default changes, we'd still be matching Cachy (although I don't see why we'd want LTO disabled)
