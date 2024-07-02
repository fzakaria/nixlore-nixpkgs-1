From: "flexiondotorg" <flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickemu: fix Samba shares
Date: Tue, 02 Jul 2024 09:12:32 +0000
Message-ID: <323133.rc1662159435@nixpkgs.nixlore.dev>
In-Reply-To: <323133.patch.9604aba3f690@nixpkgs.nixlore.dev>
References: <323133@nixpkgs.nixlore.dev> <323133.patch.9604aba3f690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323133#discussion_r1662159435
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quickemu/package.nix b/pkgs/by-name/qu/quickemu/package.nix
> @@ -73,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
>        -e '/OVMF_CODE_4M.fd/s|ovmfs=(|ovmfs=("${OVMF.firmware}","${OVMF.variables}" |' \
>        -e '/cp "''${VARS_IN}" "''${VARS_OUT}"/a chmod +w "''${VARS_OUT}"' \
>        -e 's/Icon=.*qemu.svg/Icon=qemu/' \
> +      -e 's,\$(command -v smbd),${samba}/bin/smbd,' \

`${samba}` should be `${pkgs.samba}`
