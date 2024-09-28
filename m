From: "tomcharnock-lightcone" <tomcharnock-lightcone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo-keyboard: 3.2.14 -> 4.6.2
Date: Sat, 28 Sep 2024 16:32:21 +0000
Message-ID: <337287.c2380752219@nixpkgs.nixlore.dev>
In-Reply-To: <337287@nixpkgs.nixlore.dev>
References: <337287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337287#issuecomment-2380752219
X-GitHub-Login: tomcharnock-lightcone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure, I added this
> 
> ```
>     kernelPackages = pkgs.linuxPackages_6_10;
>     extraModulePackages = [ ( config.boot.kernelPackages.callPackage ./../../tuxedo-keyboard/default.nix { } ) ];
> ```
> 
> Which then fails with
> 
> ```
> error: builder for '/nix/store/7hgvnwy3pfvwhw4rxp8mhffsxf7gz14i-tuxedo-keyboard-6.10.11-3.2.14.drv' failed with exit code 2;
>        last 10 log lines:
>        >       |                     ^
>        > /build/source/./src/clevo_acpi.c:189:18: note: in expansion of macro 'THIS_MODULE'
>        >   189 |         .owner = THIS_MODULE,
>        >       |                  ^~~~~~~~~~~
>        > cc1: some warnings being treated as errors
>        > make[3]: *** [/nix/store/l82lbbbf14fxqsn5wbgnvk7lilbn8bip-linux-6.10.11-dev/lib/modules/6.10.11/source/scripts/Makefile.build:244: /build/source/./src/clevo_acpi.o] Error 1
>        > make[2]: *** [/nix/store/l82lbbbf14fxqsn5wbgnvk7lilbn8bip-linux-6.10.11-dev/lib/modules/6.10.11/source/Makefile:1934: /build/source] Error 2
>        > make[1]: *** [/nix/store/l82lbbbf14fxqsn5wbgnvk7lilbn8bip-linux-6.10.11-dev/lib/modules/6.10.11/source/Makefile:240: __sub-make] Error 2
>        > make[1]: Leaving directory '/nix/store/l82lbbbf14fxqsn5wbgnvk7lilbn8bip-linux-6.10.11-dev/lib/modules/6.10.11/build'
>        > make: *** [Makefile:29: all] Error 2
>        For full logs, run 'nix log /nix/store/7hgvnwy3pfvwhw4rxp8mhffsxf7gz14i-tuxedo-keyboard-6.10.11-3.2.14.drv'.
> error: 1 dependencies of derivation '/nix/store/lc8n2kal64hzgkcrgk0fmlmv6a1hy2df-linux-6.10.11-modules.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/x240gksw1v1nsmp58hk98rnhmj8ks1x6-nixos-system-clawfinger-24.05.20240927.f651414.drv' failed to build
> ```
> 
> It takes the wrong driver version (3.2.14), so I guess I am doing something wrong anything

If you've got 'hardware.tuxedo-keyboard.enable = true;' or you are using `hardware.tuxedo-rs.enable = true;' or anything then it'll be pulling in the original 'tuxedo-keyboard' derivation. You'll need to add 'hardware.tuxedo-keyboard.enable = lib.mkForce false;' to prevent this original (3.2.14) derivation from being used. 

For what its worth I think that https://github.com/NixOS/nixpkgs/pull/336633 does fix this problem - but it will need 'tuxedo-rs' to implement using 'tuxedo-drivers' rather than 'tuxedo-keyboard' if that's what you are using.
