From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Support systemd-gpt-auto-root
Date: Fri, 09 Feb 2024 13:25:45 +0000
Message-ID: <282022.rc1484314895@nixpkgs.nixlore.dev>
In-Reply-To: <282022.rc1484058889@nixpkgs.nixlore.dev>
References: <282022@nixpkgs.nixlore.dev> <282022.rc1484058889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282022#discussion_r1484314895
X-GitHub-Login: arianvp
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

I do think we need to be able to do a conditional extend yes. As people might also set `root=/dev/vda3` or `root=dhcpv6` etc
