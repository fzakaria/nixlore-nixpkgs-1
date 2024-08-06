From: "ac130kz" <ac130kz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Tue, 06 Aug 2024 03:18:30 +0000
Message-ID: <332350.c2270305542@nixpkgs.nixlore.dev>
In-Reply-To: <332350@nixpkgs.nixlore.dev>
References: <332350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332350#issuecomment-2270305542
X-GitHub-Login: ac130kz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got this slightly different error log building a custom open version of 550.78 for 6.10.3 :
```
      package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
        version = "550.78";
        sha256_64bit = "sha256-NAcENFJ+ydV1SD5/EcoHjkZ+c/be/FQ2bs+9z+Sjv3M=";
        sha256_aarch64 = "sha256-2POG5RWT2H7Rhs0YNfTGHO64Q8u5lJD9l/sQCGVb+AA=";
        openSha256 = "sha256-cF9omNvfHx6gHUj2u99k6OXrHGJRpDQDcBG3jryf41Y=";
        settingsSha256 = "sha256-lZiNZw4dJw4DI/6CI0h0AHbreLm825jlufuK9EB08iw=";
        persistencedSha256 = "sha256-qDGBAcZEN/ueHqWO2Y6UhhXJiW5625Kzo1m/oJhvbj4=";
      };
```

```
building '/nix/store/64bl14bm8p49kjxai7j2w6zc9pr6mpck-nvidia-x11-550.78-6.10.3.drv'...
error: builder for '/nix/store/64bl14bm8p49kjxai7j2w6zc9pr6mpck-nvidia-x11-550.78-6.10.3.drv' failed with exit code 2;
       last 10 log lines:
       > /build/NVIDIA-Linux-x86_64-550.78/kernel/common/inc/nv-linux.h: In function 'nv_vmap':
       > /build/NVIDIA-Linux-x86_64-550.78/kernel/common/inc/nv-linux.h:674:51: warning: suggest braces around empty body in an 'if' statement [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wempty-body-Wempty-body8;;]
       >   674 |         NV_MEMDBG_ADD(ptr, page_count * PAGE_SIZE);
       >       |                                                   ^
       > make[3]: *** [/nix/store/n8p31hdqnjcvry0h4i09y6zdif43bb6d-linux-6.10.3-dev/lib/modules/6.10.3/source/Makefile:1934: /build/NVIDIA-Linux-x86_64-550.78/kernel] Error 2
       > make[2]: *** [/nix/store/n8p31hdqnjcvry0h4i09y6zdif43bb6d-linux-6.10.3-dev/lib/modules/6.10.3/source/Makefile:240: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/n8p31hdqnjcvry0h4i09y6zdif43bb6d-linux-6.10.3-dev/lib/modules/6.10.3/build'
       > make[1]: *** [Makefile:240: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/n8p31hdqnjcvry0h4i09y6zdif43bb6d-linux-6.10.3-dev/lib/modules/6.10.3/source'
       > make: *** [Makefile:85: modules] Error 2
       For full logs, run 'nix log /nix/store/64bl14bm8p49kjxai7j2w6zc9pr6mpck-nvidia-x11-550.78-6.10.3.drv'.
error: 1 dependencies of derivation '/nix/store/xw89rw8wh4d1sj0jvafcqaqqlkn4w80g-etc.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-nvidia-open-6.10.3-550.78.drv-0/build/source/kernel-open': Directory not empty
error: 1 dependencies of derivation '/nix/store/5hx50j8qmw6kv54s4d8a9yzgif862r15-firmware.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2hwsn481y1gk69zbhyy2fihi0xls81wl-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hz6n2a0zxp8kmb0pla2g1876qdjlbcf7-nixos-system-nixos-24.05.20240804.8b5b672.drv' failed to build
```

System (used to work well for 6.9.12):
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.12, NixOS, 24.05 (Uakari), 24.05.20240804.8b5b672`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/store/l0992b1shksi7k8w1x6wzi61zbs48vck-source`
 ```
