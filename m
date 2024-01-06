From: "birkb" <birkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] drbd: 9.19.1 -> 9.27.0 (utils), 9.2.7 kernel driver added
Date: Sat, 06 Jan 2024 16:57:16 +0000
Message-ID: <278984.rc1443801882@nixpkgs.nixlore.dev>
In-Reply-To: <278984.rc1443767233@nixpkgs.nixlore.dev>
References: <278984@nixpkgs.nixlore.dev> <278984.rc1443767233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278984#discussion_r1443801882
X-GitHub-Login: birkb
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

> This is oddly specific. Where does this kernel version come from, and why would it be the only one that is broken? Maybe we can make this check more general.

The [testing_bcachefs](https://github.com/NixOS/nixpkgs/pull/268394) kernel seems to be broken quite often and should be removed anyhow. I wanted to configure `meta.broken` with the generic `testing_bcachefs` name, but i have found no way to do that. Any ideas?

Btw. the testing_bcachefs kernel was broken in my case because of https://github.com/NixOS/nixpkgs/pull/268394#issuecomment-1878252393
