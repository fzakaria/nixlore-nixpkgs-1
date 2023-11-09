From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwts: use absolute path for dtc utility
Date: Thu, 09 Nov 2023 14:14:37 +0000
Message-ID: <266407.rc1388066532@nixpkgs.nixlore.dev>
In-Reply-To: <266407.patch.142e4cddafa1@nixpkgs.nixlore.dev>
References: <266407@nixpkgs.nixlore.dev> <266407.patch.142e4cddafa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266407#discussion_r1388066532
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fwts/default.nix b/pkgs/os-specific/linux/fwts/default.nix
> @@ -20,6 +20,12 @@ stdenv.mkDerivation rec {
> [...]
>        --replace "/usr/sbin/dmidecode" "${dmidecode}/bin/dmidecode" \
>        --replace "/usr/bin/iasl"       "${acpica-tools}/bin/iasl"
> +
> +    substituteInPlace src/lib/src/fwts_devicetree.c \
> +      --replace "dtc -I" "${dtc}/bin/dtc -I"
> +
> +    substituteInPlace src/devicetree/dt_base/dt_base.c \
> +      --replace "dtc -I" "${dtc}/bin/dtc -I"

```suggestion
    substituteInPlace src/lib/src/fwts_devicetree.c \
                      src/devicetree/dt_base/dt_base.c \
      --replace "dtc -I" "${dtc}/bin/dtc -I"
```

`substituteInPlace` accepts multiple files as parameters.
