From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable MS-compatible secure boot with OVMF
Date: Thu, 15 Feb 2024 18:26:22 +0000
Message-ID: <284874.rc1491439227@nixpkgs.nixlore.dev>
In-Reply-To: <284874.rc1491038103@nixpkgs.nixlore.dev>
References: <284874@nixpkgs.nixlore.dev> <284874.rc1491038103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284874#discussion_r1491439227
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -1,8 +1,23 @@
>  { stdenv, nixosTests, lib, edk2, util-linux, nasm, acpica-tools, llvmPackages
> +, fetchurl, python3, pexpect, xorriso, qemu, dosfstools, mtools
>  , csmSupport ? false, seabios
>  , fdSize2MB ? csmSupport
> -, fdSize4MB ? false
> +, fdSize4MB ? secureBoot

My understanding, which is sketchy, is that this just increases the (maximum?) size of the image on disk and of course gives more room for NVRAM data
