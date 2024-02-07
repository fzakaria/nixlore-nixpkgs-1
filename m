From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/filesystems: init overlayfs
Date: Wed, 07 Feb 2024 16:39:19 +0000
Message-ID: <286176.rc1481776305@nixpkgs.nixlore.dev>
In-Reply-To: <286176.rc1480942667@nixpkgs.nixlore.dev>
References: <286176@nixpkgs.nixlore.dev> <286176.rc1480942667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286176#discussion_r1481776305
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/overlayfs.nix b/nixos/modules/tasks/filesystems/overlayfs.nix
> @@ -0,0 +1,147 @@
> [...]
> +            assertion = (fs.overlay.lowerdir != null && fs.overlay.upperdir == null) -> (lib.length fs.overlay.lowerdir) >= 2;
> +            message = "A read only overlay (without an `upperdir`) requires at least 2 `lowerdir`s.";
> +          }
> +        ])
> +        config.fileSystems);
> +
> +      boot.initrd.systemd.services = lib.mkMerge (lib.mapAttrsToList preMountService initrdFileSystems);
> +      systemd.services = lib.mkMerge (lib.mapAttrsToList preMountService userspaceFileSystems);

Thank you for digging! Both alternatives sound fine. I'll play around with them.
