From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow using `buildDotnetModule` without pulling in ICU
Date: Tue, 07 Oct 2025 19:15:22 +0000
Message-ID: <301775.c3378363700@nixpkgs.nixlore.dev>
In-Reply-To: <301775@nixpkgs.nixlore.dev>
References: <301775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301775#issuecomment-3378363700
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Link rot'd, but it's this:
>
> [nixpkgs/pkgs/build-support/dotnet/build-dotnet-module/default.nix](https://github.com/NixOS/nixpkgs/blob/3f2ba17d1749d0bcff50f5582da81236167e5da7/pkgs/build-support/dotnet/build-dotnet-module/default.nix#L190-L192)
>
> Lines 190 to 192 in [3f2ba17](/NixOS/nixpkgs/commit/3f2ba17d1749d0bcff50f5582da81236167e5da7)
>
>  makeWrapperArgs = args.makeWrapperArgs or [ ] ++ [
>    "--prefix" "LD_LIBRARY_PATH" ":" "${dotnet-sdk.icu}/lib"
>  ];
> The NuGet dependencies derivation seems to be in scope—can that be used to determine whether `<InvariantGlobalization/>` is set?

I tried making adding ICU to the wrapper optional in `buildDotnetModule`, unfortunately something still seems to be bringing in `icu4c`.

Wrapper:
```bash
#! /nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash -e
export DOTNET_ROOT='/nix/store/ah8hwymk0bmmvj6jbdb29r2k4ripy32r-dotnet-aspnetcore-runtime-wrapped-9.0.9/share/dotnet'
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/ah8hwymk0bmmvj6jbdb29r2k4ripy32r-dotnet-aspnetcore-runtime-wrapped-9.0.9/bin'':'/':'}
PATH='/nix/store/ah8hwymk0bmmvj6jbdb29r2k4ripy32r-dotnet-aspnetcore-runtime-wrapped-9.0.9/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
exec "/nix/store/p9s7a5bayg6dy984r7gfgq172ck43sh7-ktisis-0.0.1/lib/ktisis/Ktisis"  "$@"
```
Tree:
```
/nix/store/p9s7a5bayg6dy984r7gfgq172ck43sh7-ktisis-0.0.1
├───/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66
│   ├───/nix/store/0ja5daq2yay3svg6f48spyfby7pgy5bm-xgcc-14.3.0-libgcc
│   ├───/nix/store/wwqyxsvmg41q5ckfvvv6wa50nwvz9dv4-libidn2-2.3.8
│   │   ├───/nix/store/7ndy5820h69n1pgd13viph1qjq6zhhkj-libunistring-1.3
│   │   │   └───/nix/store/7ndy5820h69n1pgd13viph1qjq6zhhkj-libunistring-1.3 [...]
│   │   └───/nix/store/wwqyxsvmg41q5ckfvvv6wa50nwvz9dv4-libidn2-2.3.8 [...]
│   └───/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66 [...]
├───/nix/store/0837wpkjb27cr70bi3pc4g2rw5v9r63l-openssl-3.5.2
│   ├───/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66 [...]
│   └───/nix/store/0837wpkjb27cr70bi3pc4g2rw5v9r63l-openssl-3.5.2 [...]
├───/nix/store/ah8hwymk0bmmvj6jbdb29r2k4ripy32r-dotnet-aspnetcore-runtime-wrapped-9.0.9
│   └───/nix/store/hjb1xc6p94xzhz80wbyjqq28r0hmrrgd-dotnet-aspnetcore-runtime-9.0.9
│       ├───/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66 [...]
│       ├───/nix/store/0837wpkjb27cr70bi3pc4g2rw5v9r63l-openssl-3.5.2 [...]
│       ├───/nix/store/xp989kyfg52803fmkzbz5py35jphcpgd-gcc-14.3.0-lib
│       │   ├───/nix/store/8b9srwwmrwmh1yl613cwwj7gydl87br6-gcc-14.3.0-libgcc
│       │   ├───/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66 [...]
│       │   └───/nix/store/xp989kyfg52803fmkzbz5py35jphcpgd-gcc-14.3.0-lib [...]
│       ├───/nix/store/hpyfq2n0qr4qj3z1f7d2diw8sql5m84f-icu4c-76.1
│       │   ├───/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66 [...]
│       │   ├───/nix/store/xp989kyfg52803fmkzbz5py35jphcpgd-gcc-14.3.0-lib [...]
│       │   └───/nix/store/hpyfq2n0qr4qj3z1f7d2diw8sql5m84f-icu4c-76.1 [...]
│       ├───/nix/store/nf6da9x3bhbf10gv5mkw25mc5alcvd23-lttng-ust-2.12.2
│       │   ├───/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66 [...]
│       │   ├───/nix/store/gp625mgwl893jd9l8q3qfgnfgrw62lfc-liburcu-0.15.3
│       │   │   ├───/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66 [...]
│       │   │   └───/nix/store/gp625mgwl893jd9l8q3qfgnfgrw62lfc-liburcu-0.15.3 [...]
│       │   ├───/nix/store/w6qs78naqpp32ffdknxa9vdp4z1r4v9r-numactl-2.0.18
│       │   │   ├───/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66 [...]
│       │   │   ├───/nix/store/xp989kyfg52803fmkzbz5py35jphcpgd-gcc-14.3.0-lib [...]
│       │   │   └───/nix/store/w6qs78naqpp32ffdknxa9vdp4z1r4v9r-numactl-2.0.18 [...]
│       │   └───/nix/store/nf6da9x3bhbf10gv5mkw25mc5alcvd23-lttng-ust-2.12.2 [...]
│       └───/nix/store/xn5g4ncd73szqypzzmd98dk8xlzncwk4-krb5-1.22.1-lib
│           ├───/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66 [...]
│           ├───/nix/store/0837wpkjb27cr70bi3pc4g2rw5v9r63l-openssl-3.5.2 [...]
│           ├───/nix/store/a3jg8g5fam9klp5ila9javf2q4wgjish-keyutils-1.6.3-lib
│           │   └───/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66 [...]
│           └───/nix/store/xn5g4ncd73szqypzzmd98dk8xlzncwk4-krb5-1.22.1-lib [...]
├───/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3
│   ├───/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66 [...]
│   └───/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3 [...]
├───/nix/store/xp989kyfg52803fmkzbz5py35jphcpgd-gcc-14.3.0-lib [...]
├───/nix/store/hpyfq2n0qr4qj3z1f7d2diw8sql5m84f-icu4c-76.1 [...]
├───/nix/store/xn5g4ncd73szqypzzmd98dk8xlzncwk4-krb5-1.22.1-lib [...]
└───/nix/store/p9s7a5bayg6dy984r7gfgq172ck43sh7-ktisis-0.0.1 [...]
```
Tree with a self-contained build:
```
/nix/store/ykxz0ivg5s6wnqfi9jhrw5pqcj8xczy2-ktisis-0.0.1
├───/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66
│   ├───/nix/store/0ja5daq2yay3svg6f48spyfby7pgy5bm-xgcc-14.3.0-libgcc
│   ├───/nix/store/wwqyxsvmg41q5ckfvvv6wa50nwvz9dv4-libidn2-2.3.8
│   │   ├───/nix/store/7ndy5820h69n1pgd13viph1qjq6zhhkj-libunistring-1.3
│   │   │   └───/nix/store/7ndy5820h69n1pgd13viph1qjq6zhhkj-libunistring-1.3 [...]
│   │   └───/nix/store/wwqyxsvmg41q5ckfvvv6wa50nwvz9dv4-libidn2-2.3.8 [...]
│   └───/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66 [...]
├───/nix/store/0837wpkjb27cr70bi3pc4g2rw5v9r63l-openssl-3.5.2
│   ├───/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66 [...]
│   └───/nix/store/0837wpkjb27cr70bi3pc4g2rw5v9r63l-openssl-3.5.2 [...]
├───/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3
│   ├───/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66 [...]
│   └───/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3 [...]
├───/nix/store/xp989kyfg52803fmkzbz5py35jphcpgd-gcc-14.3.0-lib
│   ├───/nix/store/8b9srwwmrwmh1yl613cwwj7gydl87br6-gcc-14.3.0-libgcc
│   ├───/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66 [...]
│   └───/nix/store/xp989kyfg52803fmkzbz5py35jphcpgd-gcc-14.3.0-lib [...]
├───/nix/store/hpyfq2n0qr4qj3z1f7d2diw8sql5m84f-icu4c-76.1
│   ├───/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66 [...]
│   ├───/nix/store/xp989kyfg52803fmkzbz5py35jphcpgd-gcc-14.3.0-lib [...]
│   └───/nix/store/hpyfq2n0qr4qj3z1f7d2diw8sql5m84f-icu4c-76.1 [...]
├───/nix/store/nf6da9x3bhbf10gv5mkw25mc5alcvd23-lttng-ust-2.12.2
│   ├───/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66 [...]
│   ├───/nix/store/gp625mgwl893jd9l8q3qfgnfgrw62lfc-liburcu-0.15.3
│   │   ├───/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66 [...]
│   │   └───/nix/store/gp625mgwl893jd9l8q3qfgnfgrw62lfc-liburcu-0.15.3 [...]
│   ├───/nix/store/w6qs78naqpp32ffdknxa9vdp4z1r4v9r-numactl-2.0.18
│   │   ├───/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66 [...]
│   │   ├───/nix/store/xp989kyfg52803fmkzbz5py35jphcpgd-gcc-14.3.0-lib [...]
│   │   └───/nix/store/w6qs78naqpp32ffdknxa9vdp4z1r4v9r-numactl-2.0.18 [...]
│   └───/nix/store/nf6da9x3bhbf10gv5mkw25mc5alcvd23-lttng-ust-2.12.2 [...]
├───/nix/store/xn5g4ncd73szqypzzmd98dk8xlzncwk4-krb5-1.22.1-lib
│   ├───/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66 [...]
│   ├───/nix/store/0837wpkjb27cr70bi3pc4g2rw5v9r63l-openssl-3.5.2 [...]
│   ├───/nix/store/a3jg8g5fam9klp5ila9javf2q4wgjish-keyutils-1.6.3-lib
│   │   └───/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66 [...]
│   └───/nix/store/xn5g4ncd73szqypzzmd98dk8xlzncwk4-krb5-1.22.1-lib [...]
└───/nix/store/ykxz0ivg5s6wnqfi9jhrw5pqcj8xczy2-ktisis-0.0.1 [...]
```
