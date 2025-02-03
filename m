From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add Thinkpad NXP1001 NFC support using libnfc-nci and PC/SC
Date: Mon, 03 Feb 2025 18:41:29 +0000
Message-ID: <379118.rc1939858700@nixpkgs.nixlore.dev>
In-Reply-To: <379118.patch.a05198804cdf@nixpkgs.nixlore.dev>
References: <379118@nixpkgs.nixlore.dev> <379118.patch.a05198804cdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379118#discussion_r1939858700
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/nfc-nci.nix b/nixos/modules/hardware/nfc-nci.nix
> @@ -0,0 +1,168 @@
> [...]
> +      "libnfc-nci.conf".text = generateSettings "nci";
> +      "libnfc-nxp-init.conf".text = generateSettings "init";
> +      "libnfc-nxp-pn547.conf".text = generateSettings "pn54x";
> +      "libnfc-nxp-pn548.conf".text = generateSettings "pn54x";
> +    };
> +
> +    services.udev.packages = [
> +      pkgs.linuxPackages.nxp-pn5xx

```suggestion
      config.boot.kernelPackages.nxp-pn5xx
```
