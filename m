From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickemu: fix Samba shares
Date: Tue, 02 Jul 2024 20:52:01 +0000
Message-ID: <323133.rc1663156992@nixpkgs.nixlore.dev>
In-Reply-To: <323133.patch.9604aba3f690@nixpkgs.nixlore.dev>
References: <323133@nixpkgs.nixlore.dev> <323133.patch.9604aba3f690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323133#discussion_r1663156992
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quickemu/package.nix b/pkgs/by-name/qu/quickemu/package.nix
> @@ -73,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
>        -e '/OVMF_CODE_4M.fd/s|ovmfs=(|ovmfs=("${OVMF.firmware}","${OVMF.variables}" |' \
>        -e '/cp "''${VARS_IN}" "''${VARS_OUT}"/a chmod +w "''${VARS_OUT}"' \
>        -e 's/Icon=.*qemu.svg/Icon=qemu/' \
> +      -e 's,\$(command -v smbd),${pkgs.samba}/bin/smbd,' \

Well I think I failed to make it clear, the whole check can be hardcoded to true, since it's qemu's job to find smbd, not quickemu's.
