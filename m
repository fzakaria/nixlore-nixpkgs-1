From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/tests: drop LegacyStartCommand
Date: Mon, 26 Feb 2024 13:06:11 +0000
Message-ID: <291544.rc1502583889@nixpkgs.nixlore.dev>
In-Reply-To: <291544.rc1502581689@nixpkgs.nixlore.dev>
References: <291544@nixpkgs.nixlore.dev> <291544.rc1502581689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291544#discussion_r1502583889
X-GitHub-Login: K900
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

https://github.com/canonical/multipass/blob/f51d0ccf83b42e1e6a64fbfa8de9b7602d45192e/src/platform/backends/qemu/linux/qemu_platform_detail_linux.cpp#L175-L184

_oh no_
