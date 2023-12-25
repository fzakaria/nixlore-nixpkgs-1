From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: opengl -> impure-drivers.opengl
Date: Mon, 25 Dec 2023 02:27:59 +0000
Message-ID: <276558.rc1435917863@nixpkgs.nixlore.dev>
In-Reply-To: <276558.patch.e01d1a3882d9@nixpkgs.nixlore.dev>
References: <276558@nixpkgs.nixlore.dev> <276558.patch.e01d1a3882d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276558#discussion_r1435917863
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/opengl.nix b/nixos/modules/hardware/opengl.nix
> @@ -4,35 +4,90 @@ with lib;
> [...]
> -    (mkRenamedOptionModule [ "services" "xserver" "vaapiDrivers" ] [ "hardware" "opengl" "extraPackages" ])
> +    (mkRenamedOptionModule [ "services" "xserver" "vaapiDrivers" ] [ "hardware" "impure-drivers" "packages" ])
>      (mkRemovedOptionModule [ "hardware" "opengl" "s3tcSupport" ] "S3TC support is now always enabled in Mesa.")
> +
> +    # The old option `hardware.opengl.enable` corresponds to `hardware.impure-drivers.opengl.enable` (defaults to `true`).
> +    # However, in order support transition of the systems have been setting `hardware.opengl.enable`,
> +    # we need to translate it into `hardware.impure-drivers.enable` (defaults to `false`)
> +    (mkRenamedOptionModule [ "hardware" "opengl" "enable" ] [ "hardware" "impure-drivers" "enable" ])

I think the most questionable decision is this. Maybe I shouldn't be introducing `hardware.impure-drivers.opengl.enable` at all?
