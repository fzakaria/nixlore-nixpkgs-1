From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Support systemd-gpt-auto-root
Date: Fri, 09 Feb 2024 14:34:09 +0000
Message-ID: <282022.rc1484403553@nixpkgs.nixlore.dev>
In-Reply-To: <282022.rc1484058889@nixpkgs.nixlore.dev>
References: <282022@nixpkgs.nixlore.dev> <282022.rc1484058889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282022#discussion_r1484403553
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -370,6 +384,10 @@ in
>      boot.initrd.systemd.managerEnvironment.SYSTEMD_SYSROOT_FSTAB = initrdFstab;
>      boot.initrd.systemd.services.initrd-parse-etc.environment.SYSTEMD_SYSROOT_FSTAB = initrdFstab;
>  
> +    boot.kernelParams = lib.mkIf config.boot.initrd.systemd.enable [
> +      "root=${if config.boot.initrd.gptAutoRoot.enable then "gpt-auto" else "fstab"}"
> +    ];

`systemd-gpt-auto-generator` attempts to take effect when it sees no `root=` on the cmdline. So if you don't have `root=fstab`, and then you *do* have the root fs defined in `SYSTEMD_SYSROOT_FSTAB` (which is how systemd initrd works right now), then both the gpt generator and the fstab generator will try to make mount units for the root fs and it will break.
