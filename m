From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shufflecake: init at 0.4.4
Date: Thu, 08 Feb 2024 17:25:47 +0000
Message-ID: <275805.rc1483342089@nixpkgs.nixlore.dev>
In-Reply-To: <275805.patch.2ced6caf069f@nixpkgs.nixlore.dev>
References: <275805@nixpkgs.nixlore.dev> <275805.patch.2ced6caf069f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275805#discussion_r1483342089
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/shufflecake/default.nix b/pkgs/os-specific/linux/shufflecake/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  makeFlags = kernel.makeFlags ++ [
> +    "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +  ];
> +
> +  outputs = [ "out" "bin" ];
> +
> +  installPhase = ''
> +    install -Dm555 dm-sflc.ko $out/lib/modules/${kernel.modDirVersion}/drivers/md/dm-sflc.ko

```suggestion
    install -Dm444 dm-sflc.ko $out/lib/modules/${kernel.modDirVersion}/drivers/md/dm-sflc.ko
```

kernel modules don't have to be executable.
