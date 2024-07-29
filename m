From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Mon, 29 Jul 2024 21:02:50 +0000
Message-ID: <330917.rc1695942561@nixpkgs.nixlore.dev>
In-Reply-To: <330917.rc1695813927@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev> <330917.rc1695813927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#discussion_r1695942561
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/cachyos-kernels.nix b/pkgs/os-specific/linux/kernel/cachyos-kernels.nix
> @@ -0,0 +1,155 @@
> [...]
> +      EFAULT_TCP_CONG = "bbr";
> +
> +      # Select THP
> +      TRANSPARENT_HUGEPAGE_MADVISE = null;
> +      TRANSPARENT_HUGEPAGE_ALWAYS = yes;
> +
> +      USER_NS = yes;
> +    };

If we kept them fully disabled and let users override the config, that would trigger a full kernel rebuild instead of just downloading from the nixpkgs cache. It would be best to build them as modules by default - they won't load anyway unless they're added to `boot.kernelModules`. 

I'm not sure about `ntsync`. CachyOS builds it into the kernel, but maybe it would be better if we built it as a module. I suggested `yes` here because that's what cachy does, but a module would probably be safer. I have `NTSYNC = module` in my personal config.
