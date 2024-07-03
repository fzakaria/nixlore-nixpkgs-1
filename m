From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickemu: fix Samba shares
Date: Wed, 03 Jul 2024 07:00:22 +0000
Message-ID: <323133.rc1663622242@nixpkgs.nixlore.dev>
In-Reply-To: <323133.rc1663156992@nixpkgs.nixlore.dev>
References: <323133@nixpkgs.nixlore.dev> <323133.rc1663156992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323133#discussion_r1663622242
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quickemu/package.nix b/pkgs/by-name/qu/quickemu/package.nix
> @@ -73,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
>        -e '/OVMF_CODE_4M.fd/s|ovmfs=(|ovmfs=("${OVMF.firmware}","${OVMF.variables}" |' \
>        -e '/cp "''${VARS_IN}" "''${VARS_OUT}"/a chmod +w "''${VARS_OUT}"' \
>        -e 's/Icon=.*qemu.svg/Icon=qemu/' \
> +      -e 's,\$(command -v smbd),${pkgs.samba}/bin/smbd,' \

True but if qemu fails to find smbd it will fail to start. Thus it makes sense for quickemu to figure out if qemu supports smbd. In our case we know it does, so yes, the check can be set to true. I've applied your suggestion and rebased the branch.
