From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/zfs: fix using wrong package in tests; minor cleanup
Date: Sat, 27 Jan 2024 23:42:24 +0000
Message-ID: <284263.rc1468688396@nixpkgs.nixlore.dev>
In-Reply-To: <284263.rc1468688359@nixpkgs.nixlore.dev>
References: <284263@nixpkgs.nixlore.dev> <284263.rc1468688359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284263#discussion_r1468688396
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
> @@ -8,12 +8,9 @@ with import ../lib/testing-python.nix { inherit system pkgs; };
>  let
>  
>    makeZfsTest = name:
> -    { kernelPackage ? if enableUnstable
> -                      then pkgs.zfsUnstable.latestCompatibleLinuxPackages
> -                      else pkgs.linuxPackages
> -    , enableUnstable ? false
> +    { kernelPackage

kernelPackage should be the ZFS kernel package itself, not the package set.
