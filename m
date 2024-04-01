From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sysdig: 0.35.3 -> 0.36.0
Date: Mon, 01 Apr 2024 08:34:30 +0000
Message-ID: <300630.rc1546114964@nixpkgs.nixlore.dev>
In-Reply-To: <300630.rc1546048511@nixpkgs.nixlore.dev>
References: <300630@nixpkgs.nixlore.dev> <300630.rc1546048511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300630#discussion_r1546114964
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sysdig/default.nix b/pkgs/os-specific/linux/sysdig/default.nix
> @@ -107,39 +114,37 @@ stdenv.mkDerivation rec {
> [...]
> +      "A tracepoint-based system tracing tool for Linux (with clients for other OSes)";
>      license = with licenses; [ asl20 gpl2 mit ];
> -    maintainers = [maintainers.raskin];
> -    platforms = ["x86_64-linux"] ++ platforms.darwin;
> -    broken = kernel != null && versionOlder kernel.version "4.14";
> +    maintainers = [ maintainers.raskin ];
> +    platforms = [ "x86_64-linux" ] ++ platforms.darwin;
> +    broken = kernel != null && ((versionOlder kernel.version "4.14") || (kernel.isHardened && lib.lists.findSingle (x: x == kernel.version) false true [ "4.19" "5.4" "lqx" ]));

Marking them as broken comes from the last PR https://github.com/NixOS/nixpkgs/pull/293688#issuecomment-1987811365

It appears to me e.g. in case of 4.19 (only different options but same error for all 3 hardened-kernels) that some functions got stripped out (to harden) this causes 

`/nix/store/pi6cvclrd4ca1g6z525fsa71f4ayj8n7-linux-config-4.19.309.drv`

to fail with e.g.
```
warning: unused option: CFI_CLANG
warning: unused option: CONFIG_LDISC_AUTOLOAD
error: unused option: GCC_PLUGINS
error: unused option: GCC_PLUGIN_LATENT_ENTROPY
error: unused option: GCC_PLUGIN_RANDSTRUCT
error: unused option: GCC_PLUGIN_RANDSTRUCT_PERFORMANCE
warning: unused option: GCC_PLUGIN_STRUCTLEAK
warning: unused option: GCC_PLUGIN_STRUCTLEAK_BYREF_ALL
warning: unused option: INET_DIAG_DESTROY
warning: unused option: INET_MPTCP_DIAG
warning: unused option: INET_RAW_DIAG
warning: unused option: INET_TCP_DIAG
warning: unused option: INET_UDP_DIAG
warning: unused option: IOMMU_DEFAULT_DMA_LAZY
warning: unused option: IOMMU_DEFAULT_DMA_STRICT
warning: unused option: IO_STRICT_DEVMEM
warning: unused option: SECURITY_WRITABLE_HOOKS
warning: unused option: SLS
warning: unused option: STRICT_DEVMEM
warning: unused option: UBSAN_LOCAL_BOUNDS
```

SO I think sysdig is just not supported on these hardend-kernels due to their hardening. (assumption)
