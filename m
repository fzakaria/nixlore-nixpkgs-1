From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: backport patches for block cloning tunable and default disable; zfsUnstable: 2.2.1-unstable-2023-10-21 -> 2.2.1
Date: Fri, 24 Nov 2023 16:43:21 +0000
Message-ID: <269465.rc1404530481@nixpkgs.nixlore.dev>
In-Reply-To: <269465.rc1403650590@nixpkgs.nixlore.dev>
References: <269465@nixpkgs.nixlore.dev> <269465.rc1403650590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269465#discussion_r1404530481
X-GitHub-Login: RaitoBezarius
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

You can definitely encode version checking inside `makeZfsTest` if you want, you just have to use `package` and look at its version.
