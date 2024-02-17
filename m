From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Support systemd-gpt-auto-root
Date: Sat, 17 Feb 2024 20:14:32 +0000
Message-ID: <282022.rc1493397965@nixpkgs.nixlore.dev>
In-Reply-To: <282022.rc1484058889@nixpkgs.nixlore.dev>
References: <282022@nixpkgs.nixlore.dev> <282022.rc1484058889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282022#discussion_r1493397965
X-GitHub-Login: nikstur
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

@ElvishJerricco is this a bug then? The way I understand the manpage, `systemd-gpt-auto-generator` shouldn't try to create mountpoints when they're explcitly defined in fstab. 

> It will also not create mount point configuration for directories which already contain files or if the mount point is explicitly configured in [fstab(5)](https://man7.org/linux/man-pages/man5/fstab.5.html).
