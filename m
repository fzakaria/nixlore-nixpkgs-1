From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: backport patches for block cloning tunable and default disable; zfsUnstable: 2.2.1-unstable-2023-10-21 -> 2.2.1
Date: Thu, 23 Nov 2023 18:14:30 +0000
Message-ID: <269465.rc1403650590@nixpkgs.nixlore.dev>
In-Reply-To: <269465.patch.3ca5f2a4c4d2@nixpkgs.nixlore.dev>
References: <269465@nixpkgs.nixlore.dev> <269465.patch.3ca5f2a4c4d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269465#discussion_r1403650590
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/stable.nix b/pkgs/os-specific/linux/zfs/stable.nix
> @@ -25,4 +25,12 @@ callPackage ./generic.nix args {
>    version = "2.2.0";
>  
>    sha256 = "sha256-s1sdXSrLu6uSOmjprbUa4cFsE2Vj7JX5i75e4vRnlvg=";
> +
> +  extraPatches = [
> +    ./brt-tunable.patch

Do you think we should check this in our zfs nixos test?

```
% zpool get all | grep feature@block_cloning
zroot  feature@block_cloning          disabled                       local
```

after having the flag?
