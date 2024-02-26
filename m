From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/tests: drop LegacyStartCommand
Date: Mon, 26 Feb 2024 13:04:40 +0000
Message-ID: <291544.rc1502581689@nixpkgs.nixlore.dev>
In-Reply-To: <291544.patch.a15aa7a3f35e@nixpkgs.nixlore.dev>
References: <291544@nixpkgs.nixlore.dev> <291544.patch.a15aa7a3f35e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291544#discussion_r1502581689
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/multipass/default.nix b/pkgs/tools/virtualization/multipass/default.nix
> @@ -70,8 +70,8 @@ stdenv.mkDerivation
>  
>      # Patch the patch of the OVMF binaries to use paths from the nix store.
>      substituteInPlace ./src/platform/backends/qemu/linux/qemu_platform_detail_linux.cpp \
> -      --replace "OVMF.fd" "${OVMF.fd}/FV/OVMF.fd" \
> -      --replace "QEMU_EFI.fd" "${OVMF.fd}/FV/QEMU_EFI.fd"
> +      --replace "OVMF.fd" "${OVMF.firmware}" \

Have you checked how `multipass` is using these variables?
