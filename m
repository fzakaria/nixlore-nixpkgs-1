From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfs: Fix samba freeform settings and 2.1 build
Date: Fri, 06 Sep 2024 19:47:28 +0000
Message-ID: <340165.rc1747639535@nixpkgs.nixlore.dev>
In-Reply-To: <340165.patch.9bd0b5ac0520@nixpkgs.nixlore.dev>
References: <340165@nixpkgs.nixlore.dev> <340165.patch.9bd0b5ac0520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340165#discussion_r1747639535
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
> @@ -213,8 +213,8 @@ in {
>      enableSystemdStage1 = true;
>    };
>  
> -  installerBoot = (import ./installer.nix { }).separateBootZfs;
> -  installer = (import ./installer.nix { }).zfsroot;
> +  installerBoot = (import ./installer.nix { inherit system; }).separateBootZfs;
> +  installer = (import ./installer.nix { inherit system; }).zfsroot;

Why is this now needed?
