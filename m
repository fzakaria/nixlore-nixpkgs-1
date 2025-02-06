From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add Thinkpad NXP1001 NFC support using libnfc-nci and PC/SC
Date: Thu, 06 Feb 2025 17:45:41 +0000
Message-ID: <379118.rc1945171136@nixpkgs.nixlore.dev>
In-Reply-To: <379118.rc1939673731@nixpkgs.nixlore.dev>
References: <379118@nixpkgs.nixlore.dev> <379118.rc1939673731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379118#discussion_r1945171136
X-GitHub-Login: StarGate01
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

I agree. This is probably a leftover from testing, I have removed the config option, the module now always adds these two kernel modules to the blacklist.
