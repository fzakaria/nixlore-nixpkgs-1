From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxedo-drivers: 3.2.14 -> 4.5.0
Date: Mon, 03 Jun 2024 05:33:39 +0000
Message-ID: <316708.rc1623803985@nixpkgs.nixlore.dev>
In-Reply-To: <316708.patch.b8ef83fc0c4a@nixpkgs.nixlore.dev>
References: <316708@nixpkgs.nixlore.dev> <316708.patch.b8ef83fc0c4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316708#discussion_r1623803985
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    done
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    broken = stdenv.isAarch64 || (lib.versionOlder kernel.version "5.5");
> +    description = "Keyboard and hardware I/O driver for TUXEDO Computers laptops";

```suggestion
    description = "Drivers for several platform devices for TUXEDO notebooks meant for the DKMS";
```
