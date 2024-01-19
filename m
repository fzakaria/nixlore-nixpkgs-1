From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] drbd: 9.19.1 -> 9.27.0 (utils), 9.2.7 kernel driver added
Date: Fri, 19 Jan 2024 14:49:49 +0000
Message-ID: <278984.rc1459141954@nixpkgs.nixlore.dev>
In-Reply-To: <278984.rc1443767233@nixpkgs.nixlore.dev>
References: <278984@nixpkgs.nixlore.dev> <278984.rc1443767233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278984#discussion_r1459141954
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

If the problem has gone away, can we now drop this line?
