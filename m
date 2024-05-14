From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.ena: 2.8.9 -> 2.12.0
Date: Tue, 14 May 2024 07:46:07 +0000
Message-ID: <310680.c2109505462@nixpkgs.nixlore.dev>
In-Reply-To: <310680@nixpkgs.nixlore.dev>
References: <310680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310680#issuecomment-2109505462
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird. I am rebasing to master just in case to see if there was any change. I tried building locally for 6.8 and 6.9 after rebasing and both succeeded. How can I reproduce the failing build?
```
 git log
commit 1271a9d48c61b397fc06ccc607c82d76d0a7250d (HEAD -> zhf/ena)
Author: Enric Morales <me@enric.me>
Date:   Fri May 10 23:09:10 2024 +0200

    linuxPackages.ena: 2.8.9 -> 2.12.0

commit c6e1c1fcff4f531db126eb873e7ba59cdea98d09 (upstream/master, master)
Merge: c6bff6c96035 ca83033baffb
Author: Pascal Wittmann <mail@pascal-wittmann.de>
Date:   Tue May 14 09:31:38 2024 +0200

    Merge pull request #311513 from r-ryantm/auto-update/homebank

    homebank: 5.7.4 -> 5.8
```
6.8 build log
` nix build -L .#linuxPackages_6_8.ena
ena> Running phase: unpackPhase
ena> unpacking source archive /nix/store/7nnir1y4wikh13mrhrpdz0zk6ap9m4rn-source
ena> source root is source
ena> Running phase: patchPhase
ena> Running phase: updateAutotoolsGnuConfigScriptsPhase
ena> Running phase: configurePhase
ena> substituteStream(): WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'Makefile')
ena> Running phase: buildPhase
ena> build flags: SHELL=/nix/store/h3bhzvz9ipglcybbcvkxvm4vg9lwvqg4-bash-5.2p26/bin/bash O=\$\(buildRoot\) CC=/nix/store/md6hh4rrcrf99nssvcam3qaqs3skj086-gcc-wrapper-13.2.0/bin/cc HOSTCC=/nix/store/md6hh4rrcrf99nssvcam3qaqs3skj086-gcc-wrapper-13.2.0/bin/cc HOSTLD=/nix/store/m3gq2f6iwh3g67zrs27m7w82b37l8gf8-binutils-wrapper-2.41/bin/ld ARCH=x86_64
ena> ./configure.sh --kernel-dir /nix/store/bff0fa7c0m6asg839nvqdbfzryg3y41m-linux-6.8.9-dev/lib/modules/6.8.9/build --verbose
ena> Trying to intercept CC arguments
ena> Detected compiler:  /nix/store/md6hh4rrcrf99nssvcam3qaqs3skj086-gcc-wrapper-13.2.0/bin/cc
ena> Managed to intercept CC arguments
ena> Command: /nix/store/md6hh4rrcrf99nssvcam3qaqs3skj086-gcc-wrapper-13.2.0/bin/cc -nostdinc -I/nix/store/bff0fa7c0m6asg839nvqdbfzryg3y41m-linux-6.8.9-dev/lib/modules/6.8.9/source/arch/x86/include -I./arch/x86/include/generated -I/nix/store/bff0fa7c0m6asg839nvqdbfzryg3y41m-linux-6.8.9-dev/lib/modules/6.8.9/source/include -I./include -I/nix/store/bff0fa7c0m6asg839nvqdbfzryg3y41m-linux-6.8.9-dev/lib/modules/6.8.9/source/arch/x86/include/uapi -I./arch/x86/include/generated/uapi -I/nix/store/bff0fa7c0m6asg839nvqdbfzryg3y41m-linux-6.8.9-dev/lib/modules/6.8.9/source/include/uapi -I./include/generated/uapi -include /nix/store/bff0fa7c0m6asg839nvqdbfzryg3y41m-linux-6.8.9-dev/lib/modules/6.8.9/source/include/linux/compiler-version.h -include /nix/store/bff0fa7c0m6asg839nvqdbfzryg3y41m-linux-6.8.9-dev/lib/modules/6.8.9/source/include/linux/kconfig.h -include /nix/store/bff0fa7c0m6asg839nvqdbfzryg3y41m-linux-6.8.9-dev/lib/modules/6.8.9/source/include/linux/compiler_types.h -D__KERNEL__ -fmacro-prefix-map=/nix/store/bff0fa7c0m6asg839nvqdbfzryg3y41m-linux-6.8.9-dev/lib/modules/6.8.9/source/= -std=gnu11 -fshort-wchar -funsigned-char -fno-common -fno-PIE -fno-strict-aliasing -mno-sse -mno-mmx -mno-sse2 -mno-3dnow -mno-avx -fcf-protection=branch -fno-jump-tables -m64 -falign-jumps=1 -falign-loops=1 -mno-80387 -mno-fp-ret-in-387 -mpreferred-stack-boundary=3 -mskip-rax-setup -mtune=generic -mno-red-zone -mcmodel=kernel -fno-asynchronous-unwind-tables -mindirect-branch=thunk-extern -mindirect-branch-register -mindirect-branch-cs-prefix -mfunction-return=thunk-extern -fno-jump-tables -mharden-sls=all -fpatchable-function-entry=16,16 -fno-delete-null-pointer-checks -O2 -fno-allow-store-data-races -fstack-protector-strong -ftrivial-auto-var-init=zero -fno-stack-clash-protection -pg -mrecord-mcount -mfentry -DCC_USING_FENTRY -falign-functions=16 -fstrict-flex-arrays=3 -fno-strict-overflow -fno-stack-check -fconserve-stack -g -DMODULE -DKBUILD_BASENAME="main" -DKBUILD_MODNAME="main" -D__KBUILD_MODNAME=kmod_main -fno-pie -Werror=incompatible-pointer-types -Wno-nonnull -Werror=implicit -isystem /nix/store/9hgsinpfgyvsd92v0wlvmxv9wnaal68r-gcc-13.2.0/lib/gcc/x86_64-unknown-linux-gnu/13.2.0/include
ena> ### Detection of the available kernel API ###
ena> ENA_HAVE_PCI_DEV_ID: YES
ena> ENA_HAVE_XDP_DO_FLUSH: YES
ena> ENA_HAVE_CPUMASK_LOCAL_SPREAD: YES
ena> ENA_HAVE_UPDATE_AFFINITY_HINT: YES
ena> ENA_HAVE_ETHTOOL_PUTS: YES
ena> ENA_HAVE_ETHTOOL_RXFH_PARAM: YES
ena> ### Detection completed ###
ena> make -C /nix/store/bff0fa7c0m6asg839nvqdbfzryg3y41m-linux-6.8.9-dev/lib/modules/6.8.9/build M=/build/source/kernel/linux/ena modules
ena> make[1]: Entering directory '/nix/store/bff0fa7c0m6asg839nvqdbfzryg3y41m-linux-6.8.9-dev/lib/modules/6.8.9/build'
ena>   CC [M]  /build/source/kernel/linux/ena/ena_netdev.o
ena> /build/source/kernel/linux/ena/ena_netdev.c:4040:34: warning: no previous prototype for 'check_cdesc_in_tx_cq' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
ena>  4040 | enum ena_regs_reset_reason_types check_cdesc_in_tx_cq(struct ena_adapter *adapter,
ena>       |                                  ^~~~~~~~~~~~~~~~~~~~
ena>   CC [M]  /build/source/kernel/linux/ena/ena_ethtool.o
ena>   CC [M]  /build/source/kernel/linux/ena/ena_lpc.o
ena>   CC [M]  /build/source/kernel/linux/ena/ena_phc.o
ena>   CC [M]  /build/source/kernel/linux/ena/ena_xdp.o
ena>   CC [M]  /build/source/kernel/linux/ena/dim.o
ena>   CC [M]  /build/source/kernel/linux/ena/net_dim.o
ena>   CC [M]  /build/source/kernel/linux/ena/../common/ena_com//ena_com.o
ena>   CC [M]  /build/source/kernel/linux/ena/../common/ena_com//ena_eth_com.o
ena>   CC [M]  /build/source/kernel/linux/ena/ena_sysfs.o
ena>   LD [M]  /build/source/kernel/linux/ena/ena.o
ena>   MODPOST /build/source/kernel/linux/ena/Module.symvers
ena>   CC [M]  /build/source/kernel/linux/ena/ena.mod.o
ena>   LD [M]  /build/source/kernel/linux/ena/ena.ko
ena>   BTF [M] /build/source/kernel/linux/ena/ena.ko
ena> Skipping BTF generation for /build/source/kernel/linux/ena/ena.ko due to unavailability of vmlinux
ena> make[1]: Leaving directory '/nix/store/bff0fa7c0m6asg839nvqdbfzryg3y41m-linux-6.8.9-dev/lib/modules/6.8.9/build'
ena> Running phase: installPhase
ena> Running phase: fixupPhase
ena> shrinking RPATHs of ELF executables and libraries in /nix/store/805i5csprz58f260bi3xhzympdc5gy30-ena-2.12.0-6.8.9
ena> checking for references to /build/ in /nix/store/805i5csprz58f260bi3xhzympdc5gy30-ena-2.12.0-6.8.9...
ena> patching script interpreter paths in /nix/store/805i5csprz58f260bi3xhzympdc5gy30-ena-2.12.0-6.8.9
ena> stripping (with command strip and flags -S -p) in  /nix/store/805i5csprz58f260bi3xhzympdc5gy30-ena-2.12.0-6.8.9/lib
`

6.9 build log
` nix build -L .#linuxPackages_latest.ena
source> trying https://github.com/amzn/amzn-drivers/archive/ena_linux_2.12.0.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> 100 1409k    0 1409k    0     0  1396k      0 --:--:--  0:00:01 --:--:-- 5837k
source> unpacking source archive /build/ena_linux_2.12.0.tar.gz
ena> Running phase: unpackPhase
ena> unpacking source archive /nix/store/7nnir1y4wikh13mrhrpdz0zk6ap9m4rn-source
ena> source root is source
ena> Running phase: patchPhase
ena> Running phase: updateAutotoolsGnuConfigScriptsPhase
ena> Running phase: configurePhase
ena> substituteStream(): WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'Makefile')
ena> Running phase: buildPhase
ena> build flags: SHELL=/nix/store/h3bhzvz9ipglcybbcvkxvm4vg9lwvqg4-bash-5.2p26/bin/bash O=\$\(buildRoot\) CC=/nix/store/md6hh4rrcrf99nssvcam3qaqs3skj086-gcc-wrapper-13.2.0/bin/cc HOSTCC=/nix/store/md6hh4rrcrf99nssvcam3qaqs3skj086-gcc-wrapper-13.2.0/bin/cc HOSTLD=/nix/store/m3gq2f6iwh3g67zrs27m7w82b37l8gf8-binutils-wrapper-2.41/bin/ld ARCH=x86_64
ena> ./configure.sh --kernel-dir /nix/store/7j5krfzkiw31vkkv1jy13lpfzkiryn5s-linux-6.9-dev/lib/modules/6.9.0/build --verbose
ena> Trying to intercept CC arguments
ena> Detected compiler:  /nix/store/md6hh4rrcrf99nssvcam3qaqs3skj086-gcc-wrapper-13.2.0/bin/cc
ena> Managed to intercept CC arguments
ena> Command: /nix/store/md6hh4rrcrf99nssvcam3qaqs3skj086-gcc-wrapper-13.2.0/bin/cc -nostdinc -I/nix/store/7j5krfzkiw31vkkv1jy13lpfzkiryn5s-linux-6.9-dev/lib/modules/6.9.0/source/arch/x86/include -I./arch/x86/include/generated -I/nix/store/7j5krfzkiw31vkkv1jy13lpfzkiryn5s-linux-6.9-dev/lib/modules/6.9.0/source/include -I./include -I/nix/store/7j5krfzkiw31vkkv1jy13lpfzkiryn5s-linux-6.9-dev/lib/modules/6.9.0/source/arch/x86/include/uapi -I./arch/x86/include/generated/uapi -I/nix/store/7j5krfzkiw31vkkv1jy13lpfzkiryn5s-linux-6.9-dev/lib/modules/6.9.0/source/include/uapi -I./include/generated/uapi -include /nix/store/7j5krfzkiw31vkkv1jy13lpfzkiryn5s-linux-6.9-dev/lib/modules/6.9.0/source/include/linux/compiler-version.h -include /nix/store/7j5krfzkiw31vkkv1jy13lpfzkiryn5s-linux-6.9-dev/lib/modules/6.9.0/source/include/linux/kconfig.h -include /nix/store/7j5krfzkiw31vkkv1jy13lpfzkiryn5s-linux-6.9-dev/lib/modules/6.9.0/source/include/linux/compiler_types.h -D__KERNEL__ -fmacro-prefix-map=/nix/store/7j5krfzkiw31vkkv1jy13lpfzkiryn5s-linux-6.9-dev/lib/modules/6.9.0/source/= -std=gnu11 -fshort-wchar -funsigned-char -fno-common -fno-PIE -fno-strict-aliasing -mno-sse -mno-mmx -mno-sse2 -mno-3dnow -mno-avx -fcf-protection=branch -fno-jump-tables -m64 -falign-jumps=1 -falign-loops=1 -mno-80387 -mno-fp-ret-in-387 -mpreferred-stack-boundary=3 -mskip-rax-setup -mtune=generic -mno-red-zone -mcmodel=kernel -fno-asynchronous-unwind-tables -mindirect-branch=thunk-extern -mindirect-branch-register -mindirect-branch-cs-prefix -mfunction-return=thunk-extern -fno-jump-tables -mharden-sls=all -fpatchable-function-entry=16,16 -fno-delete-null-pointer-checks -O2 -fno-allow-store-data-races -fstack-protector-strong -ftrivial-auto-var-init=zero -fno-stack-clash-protection -pg -mrecord-mcount -mfentry -DCC_USING_FENTRY -falign-functions=16 -fstrict-flex-arrays=3 -fno-strict-overflow -fno-stack-check -fconserve-stack -g -DMODULE -DKBUILD_BASENAME="main" -DKBUILD_MODNAME="main" -D__KBUILD_MODNAME=kmod_main -fno-pie -Werror=incompatible-pointer-types -Wno-nonnull -Werror=implicit -isystem /nix/store/9hgsinpfgyvsd92v0wlvmxv9wnaal68r-gcc-13.2.0/lib/gcc/x86_64-unknown-linux-gnu/13.2.0/include
ena> ### Detection of the available kernel API ###
ena> ENA_HAVE_PCI_DEV_ID: YES
ena> ENA_HAVE_XDP_DO_FLUSH: YES
ena> ENA_HAVE_CPUMASK_LOCAL_SPREAD: YES
ena> ENA_HAVE_UPDATE_AFFINITY_HINT: YES
ena> ENA_HAVE_ETHTOOL_PUTS: YES
ena> ENA_HAVE_ETHTOOL_RXFH_PARAM: YES
ena> ### Detection completed ###
ena> make -C /nix/store/7j5krfzkiw31vkkv1jy13lpfzkiryn5s-linux-6.9-dev/lib/modules/6.9.0/build M=/build/source/kernel/linux/ena modules
ena> make[1]: Entering directory '/nix/store/7j5krfzkiw31vkkv1jy13lpfzkiryn5s-linux-6.9-dev/lib/modules/6.9.0/build'
ena>   CC [M]  /build/source/kernel/linux/ena/ena_netdev.o
ena> /build/source/kernel/linux/ena/ena_netdev.c:4040:34: warning: no previous prototype for 'check_cdesc_in_tx_cq' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
ena>  4040 | enum ena_regs_reset_reason_types check_cdesc_in_tx_cq(struct ena_adapter *adapter,
ena>       |                                  ^~~~~~~~~~~~~~~~~~~~
ena>   CC [M]  /build/source/kernel/linux/ena/ena_ethtool.o
ena>   CC [M]  /build/source/kernel/linux/ena/ena_lpc.o
ena>   CC [M]  /build/source/kernel/linux/ena/ena_phc.o
ena>   CC [M]  /build/source/kernel/linux/ena/ena_xdp.o
ena>   CC [M]  /build/source/kernel/linux/ena/dim.o
ena>   CC [M]  /build/source/kernel/linux/ena/net_dim.o
ena>   CC [M]  /build/source/kernel/linux/ena/../common/ena_com//ena_com.o
ena>   CC [M]  /build/source/kernel/linux/ena/../common/ena_com//ena_eth_com.o
ena>   CC [M]  /build/source/kernel/linux/ena/ena_sysfs.o
ena>   LD [M]  /build/source/kernel/linux/ena/ena.o
ena>   MODPOST /build/source/kernel/linux/ena/Module.symvers
ena>   CC [M]  /build/source/kernel/linux/ena/ena.mod.o
ena>   LD [M]  /build/source/kernel/linux/ena/ena.ko
ena>   BTF [M] /build/source/kernel/linux/ena/ena.ko
ena> Skipping BTF generation for /build/source/kernel/linux/ena/ena.ko due to unavailability of vmlinux
ena> make[1]: Leaving directory '/nix/store/7j5krfzkiw31vkkv1jy13lpfzkiryn5s-linux-6.9-dev/lib/modules/6.9.0/build'
ena> Running phase: installPhase
ena> Running phase: fixupPhase
ena> shrinking RPATHs of ELF executables and libraries in /nix/store/0ajiqnz7i08p10rgg0fxa16lkf13gcqb-ena-2.12.0-6.9
ena> checking for references to /build/ in /nix/store/0ajiqnz7i08p10rgg0fxa16lkf13gcqb-ena-2.12.0-6.9...
ena> patching script interpreter paths in /nix/store/0ajiqnz7i08p10rgg0fxa16lkf13gcqb-ena-2.12.0-6.9
ena> stripping (with command strip and flags -S -p) in  /nix/store/0ajiqnz7i08p10rgg0fxa16lkf13gcqb-ena-2.12.0-6.9/lib
`
