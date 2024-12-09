From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update NixOS Module evremap
Date: Mon, 09 Dec 2024 07:26:07 +0000
Message-ID: <362661.rc1875492260@nixpkgs.nixlore.dev>
In-Reply-To: <362661.patch.6a5dc7cbd5a7@nixpkgs.nixlore.dev>
References: <362661@nixpkgs.nixlore.dev> <362661.patch.6a5dc7cbd5a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362661#discussion_r1875492260
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/evremap.nix b/nixos/modules/services/misc/evremap.nix
> @@ -63,6 +63,18 @@ in
> [...]
> +            type = lib.types.nullOr lib.types.str;
> +            default = null;
> +            example = "usb-0000:07:00.3-2.1.1/input0";
> +            description = ''
> +              If you have multiple devices with the same name, you can optionally
> +              specify this attribute.
> +
> +              If available, the value will be printed when running `evremap list-devices` with elevated permissions.

"If available" sounds a bit odd.
```suggestion
              The physical device name to listen on.
              
              This attribute may be specified to disambiguate multiple devices with the same device name.
              The physical device names of each device can be obtained by running `evremap list-devices` with elevated permissions.
```
