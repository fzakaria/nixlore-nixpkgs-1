From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8188eus: support kernel 6.7
Date: Tue, 06 Feb 2024 16:41:16 +0000
Message-ID: <286083.rc1480207472@nixpkgs.nixlore.dev>
In-Reply-To: <286083.patch.4b809a7a61fe@nixpkgs.nixlore.dev>
References: <286083@nixpkgs.nixlore.dev> <286083.patch.4b809a7a61fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286083#discussion_r1480207472
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix b/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix
> @@ -17,6 +17,12 @@ stdenv.mkDerivation {
>        --replace /sbin/depmod \# \
>        --replace '$(MODDESTDIR)' "$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/"
>    '';
> +  patches = [
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/aircrack-ng/rtl8188eus/pull/275.patch";

The PR https://github.com/aircrack-ng/rtl8188eus/pull/275 is not merged, so we must fetch the commits individually. Please add a comment why we need the patches
