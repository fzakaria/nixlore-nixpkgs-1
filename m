From: "WhiteBlackGoose" <WhiteBlackGoose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tuxedo-keyboard: fix compilation for kernel 6.10 and 6.11
Date: Mon, 14 Oct 2024 19:34:12 +0000
Message-ID: <336633.c2412063328@nixpkgs.nixlore.dev>
In-Reply-To: <336633@nixpkgs.nixlore.dev>
References: <336633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336633#issuecomment-2412063328
X-GitHub-Login: WhiteBlackGoose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doesn't build for me:
```
error: builder for '/nix/store/l0l897lralncq6mjj8cx1cr0wkjmsm96-tuxedo-keyboard-6.11.2-3.2.14.drv' failed with exit code 2;
       last 10 log lines:
       > /build/source/./src/uniwill_keyboard.h:1259:19: error: initialization of 'void (*)(struct platform_device *)' from incompatible pointer type 'int (*)(struct platform_device *)' [8;;https://gcc.gnu.org/onlinedocs/gcc/W
arning-Options.html#index-Wincompatible-pointer-types-Werror=incompatible-pointer-types8;;]
       >  1259 |         .remove = uniwill_keyboard_remove,
       >       |                   ^~~~~~~~~~~~~~~~~~~~~~~
       > /build/source/./src/uniwill_keyboard.h:1259:19: note: (near initialization for 'platform_driver_uniwill.<anonymous>.remove')
       > cc1: some warnings being treated as errors
       > make[3]: *** [/nix/store/q3jgpnpxqcvh4pcicb9d6ry8mhkwlh9s-linux-6.11.2-dev/lib/modules/6.11.2/source/scripts/Makefile.build:244: /build/source/./src/tuxedo_keyboard.o] Error 1
       > make[2]: *** [/nix/store/q3jgpnpxqcvh4pcicb9d6ry8mhkwlh9s-linux-6.11.2-dev/lib/modules/6.11.2/source/Makefile:1926: /build/source] Error 2
       > make[1]: *** [/nix/store/q3jgpnpxqcvh4pcicb9d6ry8mhkwlh9s-linux-6.11.2-dev/lib/modules/6.11.2/source/Makefile:224: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/q3jgpnpxqcvh4pcicb9d6ry8mhkwlh9s-linux-6.11.2-dev/lib/modules/6.11.2/build'
       > make: *** [Makefile:29: all] Error 2
       For full logs, run 'nix log /nix/store/l0l897lralncq6mjj8cx1cr0wkjmsm96-tuxedo-keyboard-6.11.2-3.2.14.drv'.
error: 1 dependencies of derivation '/nix/store/j6wr97kgdks67ypkwb8j1c7p5awpymxh-linux-6.11.2-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b38jgykmzv3chac6yhm5g0cfzhwv3hy0-nixos-system-tuxedo-infinitypro14-nixos-24.11.20241009.5633bcf.drv' failed to build
```
I just updated my flake (on unstable) to the latest version and copied tuxedo-drivers/default.nix into `tuxedo-new.nix` and added as a boot package:
```nix
  boot.extraModulePackages = [ 
    (config.boot.kernelPackages.callPackage ./tuxedo-new.nix { })
  ];
```
