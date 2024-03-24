From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkbin: add passthru for BL31 on RK3588 platform
Date: Sun, 24 Mar 2024 01:46:26 +0000
Message-ID: <298467.rc1536720592@nixpkgs.nixlore.dev>
In-Reply-To: <298467.patch.4cec4eedd5c4@nixpkgs.nixlore.dev>
References: <298467@nixpkgs.nixlore.dev> <298467.patch.4cec4eedd5c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298467#discussion_r1536720592
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rk/rkbin/package.nix b/pkgs/by-name/rk/rkbin/package.nix
> @@ -22,6 +22,7 @@ stdenv.mkDerivation {
>  
>    passthru = {
>      BL31_RK3568 = "${rkbin}/bin/rk35/rk3568_bl31_v1.44.elf";
> +    BL31_RK3588 = "${rkbin}/bin/rk35/rk3588_bl31_v1.45.elf";

The BL31 for RK3588 is built by `armTrustedFirmwareRK3588`, so this isn't really necessary.
https://github.com/NixOS/nixpkgs/blob/1db686b48bf47119f5782a62efd9b905d911e17c/pkgs/misc/uboot/default.nix#L537
