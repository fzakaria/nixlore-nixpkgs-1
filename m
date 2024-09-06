From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfs: Fix samba freeform settings and 2.1 build
Date: Fri, 06 Sep 2024 20:06:10 +0000
Message-ID: <340165.rc1747658336@nixpkgs.nixlore.dev>
In-Reply-To: <340165.rc1747639535@nixpkgs.nixlore.dev>
References: <340165@nixpkgs.nixlore.dev> <340165.rc1747639535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340165#discussion_r1747658336
X-GitHub-Login: ElvishJerricco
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

It has always been needed when building with nixpkgs as a flake. It just failed to eval :P I should separate this into another commit. Will do.
