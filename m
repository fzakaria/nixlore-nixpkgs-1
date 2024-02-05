From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/filesystems: init overlayfs
Date: Mon, 05 Feb 2024 17:16:28 +0000
Message-ID: <286176.rc1478603477@nixpkgs.nixlore.dev>
In-Reply-To: <286176.rc1477423354@nixpkgs.nixlore.dev>
References: <286176@nixpkgs.nixlore.dev> <286176.rc1477423354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286176#discussion_r1478603477
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/overlayfs.nix b/nixos/modules/tasks/filesystems/overlayfs.nix
> @@ -0,0 +1,147 @@
> [...]
> +    if config.boot.initrd.systemd.enable && (utils.fsNeededForBoot fs) then
> +      "/sysroot"
> +    else
> +      "";
> +
> +  # Returns a service that creates the required directories before the mount is
> +  # created.
> +  preMountService = _name: fs:

The ownership-changing behaviour implied by these options seems _very_ undesirable here.

Additionally, I don't think this allows a reasonable interface for specifying the filesystem that the upper/work directories are supposed to live on?
