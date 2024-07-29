From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Mon, 29 Jul 2024 20:54:25 +0000
Message-ID: <330917.rc1695911680@nixpkgs.nixlore.dev>
In-Reply-To: <330917.patch.215f790d4be7@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev> <330917.patch.215f790d4be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#discussion_r1695911680
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/cachyos-kernels.nix b/pkgs/os-specific/linux/kernel/cachyos-kernels.nix
> @@ -0,0 +1,152 @@
> [...]
> +
> +      NR_CPUS = lib.mkOverride 60 (freeform "320");
> +
> +      # Tick type
> +      HZ_PERIODIC = unset;
> +      NO_HZ_IDLE = unset;
> +      CONTEXT_TRACKING_FORCE = unset;
> +      # NO_HZ_FULL_NODEF = yes; # `error: unused option: NO_HZ_FULL_NODEF`

That `NO_HZ_FULL_NODEF` option doesn't exist anywhere in the kernel sources, you can just remove it.
