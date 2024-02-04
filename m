From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/filesystems: init overlayfs
Date: Sun, 04 Feb 2024 21:40:35 +0000
Message-ID: <286176.rc1477454185@nixpkgs.nixlore.dev>
In-Reply-To: <286176.rc1477423354@nixpkgs.nixlore.dev>
References: <286176@nixpkgs.nixlore.dev> <286176.rc1477423354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286176#discussion_r1477454185
X-GitHub-Login: arianvp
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

`RuntimeDirectory=,CacheDirectory=` and friends are also available
