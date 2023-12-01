From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] treewide: depend on `shutdown.target` if `DefaultDependencies=no` in almost every case
Date: Fri, 01 Dec 2023 00:31:06 +0000
Message-ID: <271326.rc1411457776@nixpkgs.nixlore.dev>
In-Reply-To: <271326.patch.e95b3d391516@nixpkgs.nixlore.dev>
References: <271326@nixpkgs.nixlore.dev> <271326.patch.e95b3d391516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271326#discussion_r1411457776
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -127,7 +127,8 @@ let
>          "systemd-ask-password-console.service"
>        ];
>        requiredBy = getPoolMounts prefix pool ++ [ "zfs-import.target" ];
> -      before = getPoolMounts prefix pool ++ [ "zfs-import.target" ];
> +      before = getPoolMounts prefix pool ++ [ "shutdown.target" "zfs-import.target" ];

I think this might need parens.
```suggestion
      before = (getPoolMounts prefix pool) ++ [ "shutdown.target" "zfs-import.target" ];
```
