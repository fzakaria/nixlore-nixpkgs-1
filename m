From: "AveryanAlex" <AveryanAlex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.amneziawg: init at 1.0.20240711
Date: Sat, 07 Sep 2024 18:52:55 +0000
Message-ID: <331598.rc1748906378@nixpkgs.nixlore.dev>
In-Reply-To: <331598.rc1748823954@nixpkgs.nixlore.dev>
References: <331598@nixpkgs.nixlore.dev> <331598.rc1748823954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331598#discussion_r1748906378
X-GitHub-Login: AveryanAlex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/amneziawg/default.nix b/pkgs/os-specific/linux/amneziawg/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    "apply-patches"
> +    "module"
> +  ];
> +
> +  makeFlags =
> +    kernel.makeFlags
> +    ++ [ "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" ]
> +    ++ lib.optional (lib.versionAtLeast kernel.version "5.6") "KERNEL_SOURCE_DIR=${kernel.src}";

I also think `ARCH` in your gist is not needed because it is set by `kernel.makeFlags`. I didn't checked `CROSS_COMPILE`, but, I think, it should be set too.

Use `nix --extra-experimental-features repl-flake repl ".#nixosConfigurations.hostname"`, `config.boot.kernelPackages.amneziawg.makeFlags` if you want to check current `makeFlags`.
