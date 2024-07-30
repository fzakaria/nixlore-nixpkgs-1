From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zfs: add option to import extra pools during stage 1
Date: Tue, 30 Jul 2024 05:35:58 +0000
Message-ID: <330302.rc1696334887@nixpkgs.nixlore.dev>
In-Reply-To: <330302.patch.408f02775107@nixpkgs.nixlore.dev>
References: <330302@nixpkgs.nixlore.dev> <330302.patch.408f02775107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330302#discussion_r1696334887
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -216,6 +218,23 @@ in
> [...]
> +          Name or GUID of extra ZFS pools that you wish to import during boot stage 1.
> +
> +          Most setups should use {option}`boot.zfs.extraPools` to import extra pools during
> +          stage 2 instead. The root pool(s) do not need to be listed here, as they are
> +          automatically imported based on NixOS's {option}`fileSystems` options.
> +
> +          This option is needed when encrypted pools will be unlocked over SSH as the
> +          SSH server in {option}`boot.initrd.network.ssh` only runs during stage 1.

I think this could be worded a bit better. Maybe  something like this?
```suggestion
          This option is needed when encrypted pools will be unlocked over SSH as the
          SSH server during stage 2 does not start until after file systems are mounted.
```
