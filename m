From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] usbipd: add usbipd service with autobind
Date: Mon, 03 Mar 2025 16:31:44 +0000
Message-ID: <348301.rc1977821705@nixpkgs.nixlore.dev>
In-Reply-To: <348301.patch.49c24e71ee6f@nixpkgs.nixlore.dev>
References: <348301@nixpkgs.nixlore.dev> <348301.patch.49c24e71ee6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348301#discussion_r1977821705
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/usbipd.nix b/nixos/modules/services/hardware/usbipd.nix
> @@ -0,0 +1,99 @@
> [...]
> +      "usbip-core"
> +      "usbip-host"
> +    ];
> +    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ 3240 ];
> +    services.udev.extraRules = lib.strings.concatLines (
> +      (map (
> +        dev:
> +        "ACTION==\"add\", SUBSYSTEM==\"usb\", ATTRS{idProduct}==\"${dev.productid}\", ATTRS{idVendor}==\"${dev.vendorid}\", RUN+=\"${pkgs.systemd}/bin/systemctl restart usbip-${dev.vendorid}:${dev.productid}.service\""

I think this will be more readable by using double single quotes for the overall string, so that the inner double quotes doesn't have to be escaped.
