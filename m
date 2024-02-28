From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Support systemd-gpt-auto-root
Date: Wed, 28 Feb 2024 03:51:42 +0000
Message-ID: <282022.rc1505318974@nixpkgs.nixlore.dev>
In-Reply-To: <282022.rc1484058889@nixpkgs.nixlore.dev>
References: <282022@nixpkgs.nixlore.dev> <282022.rc1484058889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282022#discussion_r1505318974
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

@nikstur I think that documentation only applies for non-root file systems. Systemd pretty much *expects* you to put `root=` on the cmdline.
