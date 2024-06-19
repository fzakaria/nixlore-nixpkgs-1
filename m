From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxedo-drivers: 3.2.14 -> 4.5.0
Date: Wed, 19 Jun 2024 07:55:17 +0000
Message-ID: <316708.rc1645612891@nixpkgs.nixlore.dev>
In-Reply-To: <316708.patch.b8ef83fc0c4a@nixpkgs.nixlore.dev>
References: <316708@nixpkgs.nixlore.dev> <316708.patch.b8ef83fc0c4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316708#discussion_r1645612891
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  makeFlags = [ "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/lib/modules/${kernel.modDirVersion}"
> +
> +    for module in clevo_acpi.ko clevo_wmi.ko \

https://github.com/NixOS/nixpkgs/pull/293017 uses INSTALL_MOD_PATH here, which I find nice
