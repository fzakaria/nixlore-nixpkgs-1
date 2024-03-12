From: "leomeinel" <leomeinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: glibc-locales
Date: Tue, 12 Mar 2024 21:35:31 +0000
Message-ID: <295433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295433
X-GitHub-Login: leomeinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NOTE: This issue was transferred from [NixOS/nix](https://github.com/NixOS/nix). I adjusted the title to better represent the issue, but haven't adjusted this comment.

**Describe the bug**

Rebuilding my current flake via `doas nixos-rebuild switch --flake .` fails due to cryptic build error with glibc-locales-2.38.

**Steps To Reproduce**

1. Rebuild my flake after installation via `doas nixos-rebuild switch --flake .`

**Expected behavior**

A successful rebuild

**`nix-env --version` output**

nix-env (Nix) 2.18.1

**Additional context**

`doas` is [more or less](https://github.com/NixOS/nixpkgs/issues/295433#issuecomment-1993254354) a drop-in `sudo` replacement which works totally fine on my system and even when switching to root with `doas su`, I get the same error.

I haven't updated the system for ~3 months. Back then, my system rebuilt and installed totally fine.

[This](https://git.meinel.link/public-leo/nixos-install) is an incomplete/outdated version of the flake. The link might be down since the repo is on the affected system :smile:. I can't publish my server's repo since it contains secrets.

Other than custom i18n settings, I haven't changed any library paths, language vars or glibc stuff in general.

*Build error for `doas nixos-rebuild switch --flake .`*

```
error: builder for '/nix/store/58i8rznjg76x9f7y5173wc4rd56bp6pn-glibc-locales-2.38-44.drv' failed with exit code 126;
       last 10 log lines:
       > applying patch /nix/store/5m4lx0qjdac14zarya9gcfpjl9klxvdc-local-qsort-memory-corruption.patch
       > patching file stdlib/qsort.c
       > patching file inet/idna.c
       > Hunk NixOS/nix#1 succeeded at 28 (offset 3 lines).
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Updating Autotools / GNU config script to a newer upstream version: ./scripts/config.sub
       > Updating Autotools / GNU config script to a newer upstream version: ./scripts/config.guess
       > Running phase: configurePhase
       > configure flags: --disable-static --prefix=/nix/store/pd37wfg8rrca3vnj7dva1n7l768qxhkx-glibc-locales-2.38-44 -C --enable-add-ons --sysconfdir=/etc --enable-stack-protector=strong --enable-bind-now --without-headers --disable-profile --enable-fortify-source --enable-static-pie --enable-cet
       > /nix/store/10i1kjjq5szjn1gp6418x8bc1hswqc90-stdenv-linux/setup: line 1282: /build/build/../glibc-2.38/configure: Permission denied
       For full logs, run 'nix log /nix/store/58i8rznjg76x9f7y5173wc4rd56bp6pn-glibc-locales-2.38-44.drv'.
error: 1 dependencies of derivation '/nix/store/dpm0ak8n07sfqj0qyvih5p45x41xkisk-nixos-system-cyan-23.11.20240311.ddcd759.drv' failed to build
```

*i18n settings*

```
i18n = {
  defaultLocale = "en_US.UTF-8";
  supportedLocales = [ "de_DE.UTF-8/UTF-8" "en_US.UTF-8/UTF-8" "en_DK.UTF-8/UTF-8" "fr_FR.UTF-8/UTF-8" "nl_NL.UTF-8/UTF-8" ];
  extraLocaleSettings = {
    LANGUAGE = "en_US.UTF-8";
    LC_ALL = "en_US.UTF-8";
    LC_ADDRESS = "en_US.UTF-8";
    LC_COLLATE = "en_US.UTF-8";
    LC_CTYPE = "en_US.UTF-8";
    LC_MESSAGES = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_TIME = "en_DK.UTF-8";
    LC_MEASUREMENT = "en_DK.UTF-8";
    LC_PAPER = "nl_NL.UTF-8";
    LC_TELEPHONE = "nl_NL.UTF-8";
    LC_IDENTIFICATION = "nl_NL.UTF-8";
  };
};
```

*`nix log /nix/store/58i8rznjg76x9f7y5173wc4rd56bp6pn-glibc-locales-2.38-44.drv`*

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/05d0yccrkp8pl5c6my29cxzzqb7a9az8-glibc-2.38.tar.xz
source root is glibc-2.38
setting SOURCE_DATE_EPOCH to timestamp 1690826056 of file glibc-2.38/wctype/wctype_l.c
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/wqm26gr75k0nczn3mydr5dqny0ybncfa-2.38-master.patch.gz
patching file stdlib/tst-realpath.c
patching file sysdeps/x86/dl-cacheinfo.h
patching file include/ifaddrs.h
patching file inet/check_pf.c
patching file nscd/Makefile
patching file nscd/connections.c
patching file nscd/gai.c
patching file sysdeps/unix/sysv/linux/check_pf.c
patching file sysdeps/x86/dl-cacheinfo.h
patching file sysdeps/x86_64/memcpy.S
patching file sysdeps/x86_64/memmove.S
patching file sysdeps/x86_64/memset.S
patching file sysdeps/i386/i686/memcpy.S
patching file sysdeps/i386/i686/mempcpy.S
patching file sysdeps/i386/i686/multiarch/memcpy_chk.c
patching file sysdeps/i386/i686/multiarch/memmove_chk.c
patching file sysdeps/i386/i686/multiarch/mempcpy_chk.c
patching file sysdeps/i386/i686/multiarch/memset_chk.c
patching file malloc/malloc.c
patching file NEWS
patching file malloc/malloc.c
patching file malloc/tst-memalign-2.c
patching file sysdeps/unix/sysv/linux/i386/tst-bz21269.c
patching file sysdeps/unix/sysv/linux/i386/tst-bz21269.c
patching file sysdeps/unix/sysv/linux/i386/tst-bz21269.c
patching file NEWS
patching file io/Makefile
patching file io/tst-fcntl-lock-lfs.c
patching file sysdeps/unix/sysv/linux/powerpc/bits/fcntl.h
patching file libio/vtables.c
patching file elf/dl-init.c
patching file NEWS
patching file elf/dl-close.c
patching file elf/dl-fini.c
patching file elf/dl-init.c
patching file elf/dso-sort-tests-1.def
patching file elf/tst-audit23.c
patching file include/link.h
patching file sysdeps/generic/ldsodefs.h
patching file elf/dl-load.c
patching file elf/dl-load.h
patching file elf/rtld.c
patching file elf/setup-vdso.h
patching file include/link.h
patching file include/link.h
patching file NEWS
patching file NEWS
patching file resolv/Makefile
patching file resolv/nss_dns/dns-host.c
patching file resolv/tst-resolv-noaaaa-vc.c
patching file nss/Makefile
patching file nss/nss_test_gai_hv2_canonname.c
patching file nss/tst-nss-gai-hv2-canonname.c
patching file nss/tst-nss-gai-hv2-canonname.h
patching file nss/tst-nss-gai-hv2-canonname.root/postclean.req
patching file nss/tst-nss-gai-hv2-canonname.root/tst-nss-gai-hv2-canonname.script
patching file sysdeps/posix/getaddrinfo.c
patching file iconv/iconv_prog.c
patching file string/tester.c
patching file manual/job.texi
patching file nss/Makefile
patching file nss/tst-nss-gai-hv2-canonname.c
patching file sysdeps/posix/getaddrinfo.c
patching file NEWS
patching file sysdeps/generic/unsecvars.h
patching file NEWS
patching file elf/dl-tunables.c
patching file elf/tst-env-setuid-tunables.c
patching file elf/dl-load.c
patching file elf/dl-load.h
patching file elf/rtld.c
patching file elf/setup-vdso.h
patching file include/link.h
patching file NEWS
patching file elf/dl-close.c
patching file elf/dl-fini.c
patching file elf/dl-init.c
patching file elf/dso-sort-tests-1.def
patching file elf/tst-audit23.c
patching file sysdeps/generic/ldsodefs.h
patching file include/link.h
patching file NEWS
patching file sysdeps/pthread/sem_open.c
patching file elf/readelflib.c
patching file sysdeps/loongarch/dl-trampoline.h
patching file elf/dl-tls.c
patching file elf/Makefile
patching file elf/tst-tlsgap-mod0.c
patching file elf/tst-tlsgap-mod1.c
patching file elf/tst-tlsgap-mod2.c
patching file elf/tst-tlsgap.c
patching file NEWS
patching file sysdeps/x86_64/dl-tlsdesc.S
patching file NEWS
patching file sysdeps/x86_64/dl-tlsdesc.S
patching file NEWS
patching file NEWS
patching file sysdeps/posix/getaddrinfo.c
patching file NEWS
patching file libio/wfileops.c
patching file misc/Makefile
patching file misc/syslog.c
patching file misc/tst-syslog-long-progname.c
patching file misc/tst-syslog-long-progname.root/postclean.req
patching file misc/syslog.c
patching file misc/syslog.c
applying patch /nix/store/8haph3ng4mgsqr6p4024vj8k6kg3mqc4-nix-locale-archive.patch
patching file locale/loadarchive.c
patching file locale/programs/locale.c
Hunk NixOS/nix#1 succeeded at 632 (offset -1 lines).
Hunk NixOS/nix#2 succeeded at 662 (offset -1 lines).
patching file locale/programs/locarchive.c
Hunk NixOS/nix#1 succeeded at 116 (offset -1 lines).
Hunk NixOS/nix#2 succeeded at 593 (offset -1 lines).
applying patch /nix/store/b1w7zbvm39ff1i52iyjggyvw2rdxz104-dont-use-system-ld-so-cache.patch
patching file elf/Makefile
Hunk NixOS/nix#1 succeeded at 1415 with fuzz 2 (offset 746 lines).
patching file elf/dl-diagnostics.c
patching file elf/ldconfig.c
Hunk NixOS/nix#1 succeeded at 47 with fuzz 1 (offset -10 lines).
patching file sysdeps/generic/dl-cache.h
applying patch /nix/store/mnglr8rr7nl444h7p50ysyq8qd0fm1lm-dont-use-system-ld-so-preload.patch
patching file elf/rtld.c
Hunk NixOS/nix#1 succeeded at 1865 (offset 352 lines).
applying patch /nix/store/za0pg7fmysrcwrqcal26fnmzw6vycgdn-fix_path_attribute_in_getconf.patch
patching file sysdeps/unix/confstr.h
applying patch /nix/store/7kw224hdyxd7115lrqh9a4dv2x8msq2s-fix-x64-abi.patch
patching file elf/dl-tls.c
Hunk NixOS/nix#1 succeeded at 933 (offset 106 lines).
applying patch /nix/store/001gp43bjqzx60cg345n2slzg7131za8-nix-nss-open-files.patch
patching file nss/nss_files/files-XXX.c
Hunk NixOS/nix#1 succeeded at 73 (offset -2 lines).
patching file nss/nss_files/files-proto.c
Hunk NixOS/nix#1 succeeded at 21 (offset -2 lines).
patching file nss/nss_files/files-service.c
Hunk NixOS/nix#1 succeeded at 22 (offset -2 lines).
applying patch /nix/store/k06glk8f3dxj3k0m9b9y7ph2nbnd1ns0-0001-Revert-Remove-all-usage-of-BASH-or-BASH-in-installed.patch
patching file debug/Makefile
Hunk NixOS/nix#1 succeeded at 334 (offset 69 lines).
patching file debug/xtrace.sh
patching file elf/Makefile
Hunk NixOS/nix#1 succeeded at 245 (offset -5 lines).
Hunk NixOS/nix#2 succeeded at 1393 (offset -4 lines).
patching file elf/ldd.bash.in
patching file elf/sotruss.sh
patching file malloc/Makefile
Hunk NixOS/nix#1 succeeded at 310 (offset 4 lines).
patching file malloc/memusage.sh
patching file timezone/Makefile
applying patch /nix/store/sj0qllprnrmk1cqnnk57vvn2cqgjynbx-reenable_DT_HASH.patch
patching file Makeconfig
applying patch /nix/store/5m4lx0qjdac14zarya9gcfpjl9klxvdc-local-qsort-memory-corruption.patch
patching file stdlib/qsort.c
patching file inet/idna.c
Hunk NixOS/nix#1 succeeded at 28 (offset 3 lines).
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./scripts/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./scripts/config.guess
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
configure flags: --disable-static --prefix=/nix/store/pd37wfg8rrca3vnj7dva1n7l768qxhkx-glibc-locales-2.38-44 -C --enable-add-ons --sysconfdir=/etc --enable-stack-protector=strong --enable-bind-now --without-headers --disable-profile --enable-fortify-source --enable-static-pie --enable-cet
/nix/store/10i1kjjq5szjn1gp6418x8bc1hswqc90-stdenv-linux/setup: line 1282: /build/build/../glibc-2.38/configure: Permission denied
```

**Priorities**

Add :+1: to [issues you find important](https://github.com/NixOS/nix/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295433
