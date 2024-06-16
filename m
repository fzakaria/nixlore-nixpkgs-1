From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/lprint: Initial lprint service
Date: Sun, 16 Jun 2024 01:56:42 +0000
Message-ID: <317475.rc1641593597@nixpkgs.nixlore.dev>
In-Reply-To: <317475.patch.386e676524c0@nixpkgs.nixlore.dev>
References: <317475@nixpkgs.nixlore.dev> <317475.patch.386e676524c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317475#discussion_r1641593597
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/lprint.nix b/nixos/modules/services/printing/lprint.nix
> @@ -0,0 +1,520 @@
> [...]
> +      }
> +      UUID ${magicUUID}
> +    '' + (lib.concatStringsSep "\n" (lib.attrValues (lib.mapAttrsToList (printerId: (printerConfig: {
> +      name = printerId;
> +      config = ''
> +        <Printer did="" driver="${printerConfig.printerOptions.driver}" id="${printerId}" name="${printerConfig.printerOptions.name}" state="3" uri="${printerConfig.printerOptions.uri}">
> +        ${lib.optionalString (printerConfig.papplOptions.dnssdName != null) "DNSSDName ${printerConfig.papplOptions.dnssdName}"}
> +        ${lib.optionalString (printerConfig.papplOptions.contact != null) "Contact ${printerConfig.papplOptions.contact}"}

this IMO is a proper use of a nullable type and a null check
