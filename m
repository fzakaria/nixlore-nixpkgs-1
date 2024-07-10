From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/lprint: Initial lprint service
Date: Wed, 10 Jul 2024 01:54:39 +0000
Message-ID: <317475.rc1671449539@nixpkgs.nixlore.dev>
In-Reply-To: <317475.patch.386e676524c0@nixpkgs.nixlore.dev>
References: <317475@nixpkgs.nixlore.dev> <317475.patch.386e676524c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317475#discussion_r1671449539
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/lprint.nix b/nixos/modules/services/printing/lprint.nix
> @@ -0,0 +1,475 @@
> [...]
> +
> +    environment.etc."lprint.conf".text = ''
> +      ${lib.optionalString (cfg.papplOptions.dnssdName != null) "DNSSDName ${cfg.papplOptions.dnssdName}"}
> +      ${lib.optionalString (cfg.papplOptions.contact != null) "Contact ${cfg.papplOptions.contact}"}
> +      ${lib.optionalString (cfg.papplOptions.defaultPrinterID != null) "DefaultPrinterID ${cfg.papplOptions.defaultPrinterID}"}
> +      ${lib.optionalString (cfg.papplOptions.maxImageSize != null) "MaxImageSize ${toString cfg.papplOptions.maxImageSize.maxSize} ${toString cfg.papplOptions.maxImageSize.width} ${toString cfg.papplOptions.maxImageSize.height}"}
> +      UUID ${magicUUID}
> +    '' + (lib.concatStringsSep "\n" (lib.mapAttrsToList (printerId: (printerConfig: {

`lib.concatStringsSep "\n"` can be replaced by `lib.concatLines`
