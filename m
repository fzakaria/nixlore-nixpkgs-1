From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flashrom: 1.3.0 -> 1.4.0
Date: Tue, 30 Jul 2024 00:12:45 +0000
Message-ID: <330581.c2257227272@nixpkgs.nixlore.dev>
In-Reply-To: <330581@nixpkgs.nixlore.dev>
References: <330581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330581#issuecomment-2257227272
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was waiting for ofborg to finish the darwin builds before merging this. Unfortunately x86_64-darwin failed:

```
FAILED: tests/flashrom_unit_tests.p/erase_func_algo.c.o 
clang -Itests/flashrom_unit_tests.p -Itests -I../tests -I../include -I/nix/store/cdqpvwakdw8pijxbx5s9q4vzagpzpvyr-cmocka-1.1.7/include -I/nix/store/ixz3hwjcnji6lmc6d1c70j29fqfh7w8w-libusb-1.0.27-dev/include/libusb-1.0 -I/nix/store/aaykkdhkn65kxi37m74krq99x6zc7kk9-libftdi-1.5-unstable-2023-12-21/include/libftdi1 -fdiagnostics-color=always -Wall -Winvalid-pch -Wextra -Werror -std=c99 -Wshadow -Wmissing-prototypes -Wwrite-strings -Wno-unused-parameter -Wno-address-of-packed-member -Wno-enum-conversion -Wno-missing-braces -D_DEFAULT_SOURCE -D_POSIX_C_SOURCE=200809L -D_BSD_SOURCE -D__BSD_VISIBLE -D__XSI_VISIBLE -D_NETBSD_SOURCE -D_DARWIN_C_SOURCE '-DFLASHROM_VERSION="1.4.0"' -DHAVE_CLOCK_GETTIME=1 -DHAVE_STRNLEN=1 -DHAVE_GETOPT_H=1 -DHAVE_UTSNAME=1 -DIS_WINDOWS=0 -D__FLASHROM_LITTLE_ENDIAN__=1 -includestdlib.h -includeunittest_env.h -DCONFIG_DELAY_MINIMUM_SLEEP_US=100000 -DCONFIG_BUSPIRATE_SPI=1 -DCONFIG_CH341A_SPI=1 -DCONFIG_CH347_SPI=1 -DCONFIG_DEDIPROG=1 -DCONFIG_DEVELOPERBOX_SPI=1 -DCONFIG_DIGILENT_SPI=1 -DCONFIG_DIRTYJTAG_SPI=1 -DCONFIG_DUMMY=1 -DCONFIG_FT2232_SPI=1 -DCONFIG_PICKIT2_SPI=1 -DCONFIG_PONY_SPI=1 -DCONFIG_RAIDEN_DEBUG_SPI=1 -DCONFIG_SERPROG=1 -DCONFIG_STLINKV3_SPI=1 -DCONFIG_USBBLASTER_SPI=1 -DCONFIG_DEFAULT_PROGRAMMER_NAME=NULL '-DCONFIG_DEFAULT_PROGRAMMER_ARGS=""' -ffunction-sections -fdata-sections -U_FORTIFY_SOURCE -DFLASHROM_TEST -MD -MQ tests/flashrom_unit_tests.p/erase_func_algo.c.o -MF tests/flashrom_unit_tests.p/erase_func_algo.c.o.d -o tests/flashrom_unit_tests.p/erase_func_algo.c.o -c ../tests/erase_func_algo.c
../tests/erase_func_algo.c:210:4: error: too many arguments provided to function-like macro invocation
                        block_erase_chip_3,     // 4 bytes
                        ^
/nix/store/hmchx96ysd0h19p7kx0w12pljkbp30j3-Libsystem-1238.60.2/include/secure/_string.h:64:9: note: macro 'memcpy' defined here
#define memcpy(dest, src, len)                                  \
        ^
../tests/erase_func_algo.c:206:2: note: parentheses are required around macro argument containing braced initializer list
        memcpy(g_test_erase_injector,
        ^
../tests/erase_func_algo.c:1026:4: error: too many arguments provided to function-like macro invocation
                        }
                        ^
/nix/store/hmchx96ysd0h19p7kx0w12pljkbp30j3-Libsystem-1238.60.2/include/secure/_string.h:64:9: note: macro 'memcpy' defined here
#define memcpy(dest, src, len)                                  \
        ^
../tests/erase_func_algo.c:1020:2: note: parentheses are required around macro argument containing braced initializer list
        memcpy(
        ^
../tests/erase_func_algo.c:1239:4: error: too many arguments provided to function-like macro invocation
                        block_erase_chip_with_protected_region_3,
                        ^
/nix/store/hmchx96ysd0h19p7kx0w12pljkbp30j3-Libsystem-1238.60.2/include/secure/_string.h:64:9: note: macro 'memcpy' defined here
#define memcpy(dest, src, len)                                  \
        ^
../tests/erase_func_algo.c:1235:2: note: parentheses are required around macro argument containing braced initializer list
        memcpy(g_test_erase_injector,
        ^
../tests/erase_func_algo.c:1328:4: error: too many arguments provided to function-like macro invocation
                        block_erase_chip_with_protected_region_3,
                        ^
/nix/store/hmchx96ysd0h19p7kx0w12pljkbp30j3-Libsystem-1238.60.2/include/secure/_string.h:64:9: note: macro 'memcpy' defined here
#define memcpy(dest, src, len)                                  \
        ^
../tests/erase_func_algo.c:1324:2: note: parentheses are required around macro argument containing braced initializer list
        memcpy(g_test_erase_injector,
        ^
4 errors generated.
ninja: build stopped: subcommand failed.
error: builder for '/nix/store/3085k8kdsxsb1cl0ik8azn7l1dcy1gpn-flashrom-1.4.0.drv' failed with exit code 1;
       last 10 log lines:
       >                         block_erase_chip_with_protected_region_3,
       >                         ^
       > /nix/store/hmchx96ysd0h19p7kx0w12pljkbp30j3-Libsystem-1238.60.2/include/secure/_string.h:64:9: note: macro 'memcpy' defined here
       > #define memcpy(dest, src, len)                                  \
       >         ^
       > ../tests/erase_func_algo.c:1324:2: note: parentheses are required around macro argument containing braced initializer list
       >         memcpy(g_test_erase_injector,
       >         ^
       > 4 errors generated.
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/3085k8kdsxsb1cl0ik8azn7l1dcy1gpn-flashrom-1.4.0.drv'.
```

https://logs.ofborg.org/?key=nixos/nixpkgs.330581&attempt_id=2abb57f4-c2ba-4280-a590-673885553f12

Old version builds fine on hydra: https://hydra.nixos.org/job/nixpkgs/trunk/flashrom.x86_64-darwin
