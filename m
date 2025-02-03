From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add Thinkpad NXP1001 NFC support using libnfc-nci and PC/SC
Date: Mon, 03 Feb 2025 16:21:22 +0000
Message-ID: <379118.rc1939673731@nixpkgs.nixlore.dev>
In-Reply-To: <379118.patch.a05198804cdf@nixpkgs.nixlore.dev>
References: <379118@nixpkgs.nixlore.dev> <379118.patch.a05198804cdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379118#discussion_r1939673731
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/nfc-nci.nix b/nixos/modules/hardware/nfc-nci.nix
> @@ -0,0 +1,168 @@
> [...]
> +{
> +  options.hardware.nfc-nci = {
> +    enable = lib.mkEnableOption "PN5xx kernel module with udev rules, libnfc-nci userland, and optional ifdnfc-nci PC/SC driver";
> +
> +    blacklistedKernelModules = lib.mkOption {
> +      type = lib.types.listOf lib.types.str;
> +      default = [
> +        "nxp_nci_i2c"

We should preserve this when setting the option, shouldn't we? Also does this need to be an option at all?
