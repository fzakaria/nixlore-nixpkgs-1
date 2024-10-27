From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.tsme-test: init at 6.6.68-unstable-2022-12-07
Date: Sun, 27 Oct 2024 11:40:09 +0000
Message-ID: <351062.rc1818069436@nixpkgs.nixlore.dev>
In-Reply-To: <351062.r2397508963@nixpkgs.nixlore.dev>
References: <351062@nixpkgs.nixlore.dev> <351062.r2397508963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351062#discussion_r1818069436
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mem-encryption-tests/default.nix b/pkgs/os-specific/linux/mem-encryption-tests/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +    "INSTALL_MOD_PATH=$(out)"
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/lib/modules/${kernel.modDirVersion}/extra
> +    cp tsme-test.ko $out/lib/modules/${kernel.modDirVersion}/extra

```suggestion
    install -Dm644 -t $out/lib/modules/${kernel.modDirVersion}/extra tsme-test.ko
```
Not tested.
