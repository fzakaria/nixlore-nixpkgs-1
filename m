From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ena: 2.13.3 -> 2.14.0
Date: Sat, 10 May 2025 15:21:34 +0000
Message-ID: <405411.c2868961937@nixpkgs.nixlore.dev>
In-Reply-To: <405411@nixpkgs.nixlore.dev>
References: <405411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405411#issuecomment-2868961937
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsure why the bot had an issue, but it works for me under aarch64:

```
sielicki in 🌐 goldendog in ~
❯ nix build github:r-ryantm/nixpkgs/auto-update/linuxPackages.ena#linuxKernel.packages.linux_5_10.ena

sielicki in 🌐 goldendog in ~
❯ PAGER=cat nix log -L github:r-ryantm/nixpkgs/auto-update/linuxPackages.ena#linuxKernel.packages.linux_5_10.ena
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/3h1399wlbii0znwgf6rs516b0v49fyr3-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/kwcyvgdg98n98hqapaz8sw92pc2s78x6-bash-5.2p37/bin/bash ARCH=arm64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/zz5qps98jkvilql0gs9mqxzpk4ic2zj7-linux-5.10.237-dev/lib/modules/5.10.237/build
./configure.sh --kernel-dir /nix/store/zz5qps98jkvilql0gs9mqxzpk4ic2zj7-linux-5.10.237-dev/lib/modules/5.10.237/build --verbose
Trying to intercept CC arguments
Detected compiler:  gcc
Managed to intercept CC arguments
Command: gcc -nostdinc -isystem /nix/store/s66m5ibyslc8ywz74cbck2wb7fpvjbqg-gcc-14.2.1.20250322/lib/gcc/aarch64-unknown-linux-gnu/14.2.1/include -I/nix/store/zz5qps98jkvilql0gs9mqxzpk4ic2zj7-linux-5.10.237-dev/lib/modules/5.10.237/source/arch/arm64/include -I./arch/arm64/include/generated -I/nix/store/zz5qps98jkvilql0gs9mqxzpk4ic2zj7-linux-5.10.237-dev/lib/modules/5.10.237/source/include -I./include -I/nix/store/zz5qps98jkvilql0gs9mqxzpk4ic2zj7-linux-5.10.237-dev/lib/modules/5.10.237/source/arch/arm64/include/uapi -I./arch/arm64/include/generated/uapi -I/nix/store/zz5qps98jkvilql0gs9mqxzpk4ic2zj7-linux-5.10.237-dev/lib/modules/5.10.237/source/include/uapi -I./include/generated/uapi -include /nix/store/zz5qps98jkvilql0gs9mqxzpk4ic2zj7-linux-5.10.237-dev/lib/modules/5.10.237/source/include/linux/kconfig.h -include /nix/store/zz5qps98jkvilql0gs9mqxzpk4ic2zj7-linux-5.10.237-dev/lib/modules/5.10.237/source/include/linux/compiler_types.h -D__KERNEL__ -mlittle-endian -DCC_USING_PATCHABLE_FUNCTION_ENTRY -DKASAN_SHADOW_SCALE_SHIFT=3 -fmacro-prefix-map=/nix/store/zz5qps98jkvilql0gs9mqxzpk4ic2zj7-linux-5.10.237-dev/lib/modules/5.10.237/source/= -fno-strict-aliasing -fno-common -fshort-wchar -fno-PIE -std=gnu89 -mgeneral-regs-only -DCONFIG_CC_HAS_K_CONSTRAINT=1 -mabi=lp64 -fno-asynchronous-unwind-tables -fno-unwind-tables -mbranch-protection=pac-ret+leaf -DARM64_ASM_ARCH="armv8.4-a" -DKASAN_SHADOW_SCALE_SHIFT=3 -fno-delete-null-pointer-checks -O2 -fno-allow-store-data-races -fstack-protector-strong -fno-omit-frame-pointer -fno-optimize-sibling-calls -ftrivial-auto-var-init=zero -g -fpatchable-function-entry=2 -fno-strict-overflow -fno-stack-check -fconserve-stack -fno-builtin-wcslen -mstack-protector-guard=sysreg -mstack-protector-guard-reg=sp_el0 -mstack-protector-guard-offset=1368 -DMODULE -DKBUILD_BASENAME="main" -DKBUILD_MODNAME="main" -fno-pie -Werror=incompatible-pointer-types -Wno-nonnull -Werror=implicit -isystem /nix/store/s66m5ibyslc8ywz74cbck2wb7fpvjbqg-gcc-14.2.1.20250322/lib/gcc/aarch64-unknown-linux-gnu/14.2.1/include
### Detection of the available kernel API ###
ENA_HAVE_PCI_DEV_ID: YES
ENA_HAVE_XDP_DO_FLUSH: YES
ENA_HAVE_CPUMASK_LOCAL_SPREAD: YES
ENA_HAVE_UPDATE_AFFINITY_HINT: NO
ENA_HAVE_ETHTOOL_PUTS: NO
ENA_HAVE_ETHTOOL_RXFH_PARAM: NO
ENA_HAVE_ETHTOOL_OPS_SUPPORTED_COALESCE_PARAMS: YES
ENA_HAVE_ETH_HW_ADDR_SET: YES
ENA_XSK_BUFF_DMA_SYNC_SINGLE_ARG: NO
ENA_NAPI_ALLOC_SKB_EXPLICIT_GFP_MASK: YES
ENA_ETHTOOL_NFC_IPV6_SUPPORTED: YES
ENA_HAVE_KERNEL_ETHTOOL_TS_INFO: NO
ENA_HAVE_XDP_FEATURES_SET_REDIRECT_TARGET: NO
ENA_HAVE_XDP_SET_FEATURES_FLAG: NO
ENA_HAVE_NETDEV_XDP_FEATURES: NO
ENA_PHC_SUPPORT_ADJFINE: YES
ENA_NAPI_IRQ_AND_QUEUE_ASSOC: NO
ENA_PHC_SUPPORT_ADJFREQ: YES
ENA_NET_DIM_SAMPLE_PARAM_BY_REF: NO
ENA_HAVE_SKB_FRAG_FILL_PAGE_DESC: NO
ENA_HAVE_XDP_MB_DEPS: NO
ENA_NETIF_ENABLE_CPU_RMAP: NO
ENA_HAVE_SKB_METADATA_SET: YES
ENA_HAVE_DEL_TIMER: YES
ENA_NETIF_NAPI_ADD_CONFIG: NO
### Detection completed ###
make -C /nix/store/zz5qps98jkvilql0gs9mqxzpk4ic2zj7-linux-5.10.237-dev/lib/modules/5.10.237/build M=/build/source/kernel/linux/ena modules
make[1]: Entering directory '/nix/store/zz5qps98jkvilql0gs9mqxzpk4ic2zj7-linux-5.10.237-dev/lib/modules/5.10.237/build'
  CC [M]  /build/source/kernel/linux/ena/ena_netdev.o
  CC [M]  /build/source/kernel/linux/ena/ena_ethtool.o
  CC [M]  /build/source/kernel/linux/ena/ena_lpc.o
  CC [M]  /build/source/kernel/linux/ena/ena_phc.o
  CC [M]  /build/source/kernel/linux/ena/ena_xdp.o
  CC [M]  /build/source/kernel/linux/ena/dim.o
  CC [M]  /build/source/kernel/linux/ena/net_dim.o
  CC [M]  /build/source/kernel/linux/ena/../common/ena_com//ena_com.o
  CC [M]  /build/source/kernel/linux/ena/../common/ena_com//ena_eth_com.o
  CC [M]  /build/source/kernel/linux/ena/ena_sysfs.o
  LD [M]  /build/source/kernel/linux/ena/ena.o
/nix/store/8di4ph9libb1mj7j23i9q8wlxkj88pfy-binutils-2.44/bin/ld: warning: -z relro ignored
  MODPOST /build/source/kernel/linux/ena/Module.symvers
  CC [M]  /build/source/kernel/linux/ena/ena.mod.o
  LD [M]  /build/source/kernel/linux/ena/ena.ko
/nix/store/8di4ph9libb1mj7j23i9q8wlxkj88pfy-binutils-2.44/bin/ld: warning: -z relro ignored
make[1]: Leaving directory '/nix/store/zz5qps98jkvilql0gs9mqxzpk4ic2zj7-linux-5.10.237-dev/lib/modules/5.10.237/build'
buildPhase completed in 40 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/84ad65vjbgy97rb376sndzdyzid31ncz-ena-2.14.0-5.10.237
checking for references to /build/ in /nix/store/84ad65vjbgy97rb376sndzdyzid31ncz-ena-2.14.0-5.10.237...
patching script interpreter paths in /nix/store/84ad65vjbgy97rb376sndzdyzid31ncz-ena-2.14.0-5.10.237
stripping (with command strip and flags -S -p) in  /nix/store/84ad65vjbgy97rb376sndzdyzid31ncz-ena-2.14.0-5.10.237/lib
```
