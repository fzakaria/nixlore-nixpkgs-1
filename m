From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] drbd: 9.19.1 -> 9.27.0 (utils), 9.2.7 kernel driver added
Date: Mon, 08 Jan 2024 23:43:33 +0000
Message-ID: <278984.rc1445481650@nixpkgs.nixlore.dev>
In-Reply-To: <278984.rc1443767233@nixpkgs.nixlore.dev>
References: <278984@nixpkgs.nixlore.dev> <278984.rc1443767233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278984#discussion_r1445481650
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/drbd/driver.nix b/pkgs/os-specific/linux/drbd/driver.nix
> @@ -0,0 +1,59 @@
> [...]
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ birkb ];
> +    longDescription = ''
> +       DRBD is a software-based, shared-nothing, replicated storage solution
> +       mirroring the content of block devices (hard disks, partitions, logical volumes, and so on) between hosts.
> +    '';
> +    broken = kernel.version == "6.5.13-bcachefs-unstable-2023-06-28";

Is that line needed at all since https://github.com/NixOS/nixpkgs/commit/39805096cb9226f357364bdf9cc5492a8429b2ce?

I don't see the relationship between drbd and bcachefs. Even with `broken = !kernel.meta.broken;` I still do not think the drbd package should care at all if the user chooses to build broken kernels. It is not done by any other driver package either.
