From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.yt6801: init at 1.0.29
Date: Fri, 22 Nov 2024 09:29:56 +0000
Message-ID: <349513.rc1853604154@nixpkgs.nixlore.dev>
In-Reply-To: <349513.patch.89f4126ef6c6@nixpkgs.nixlore.dev>
References: <349513@nixpkgs.nixlore.dev> <349513.patch.89f4126ef6c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349513#discussion_r1853604154
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/yt6801/default.nix b/pkgs/os-specific/linux/yt6801/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  '';
> +
> +  makeFlags = [
> +    "KERNELRELEASE=${kernel.modDirVersion}"
> +    "KSRC_BASE="
> +    "KSRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +    "KDST=kernel/drivers/net/ethernet/motorcomm"
> +    "INSTALL_MOD_PATH=$(out)"

```suggestion
    "INSTALL_MOD_PATH=${placeholder "out"}"
```
