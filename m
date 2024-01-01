From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dump1090: 8.2 -> 9.0
Date: Mon, 01 Jan 2024 13:49:56 +0000
Message-ID: <278008.r1799808475@nixpkgs.nixlore.dev>
In-Reply-To: <278008@nixpkgs.nixlore.dev>
References: <278008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278008#pullrequestreview-1799808475
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

On darwin:
```sh
dump1090> clang  -I. -D_POSIX_C_SOURCE=200112L -DMODES_DUMP1090_VERSION=\"unknown\" -DMODES_DUMP1090_VARIANT=\"dump1090-fa\" -DMISSING_NANOSLEEP -DENABLE_CPUFEATURES -Icpu_features/include -DENABLE_RTLSDR -DENABLE_BLADERF -DENABLE_HACKRF -DSTARCH_MIX_X86 -O3 -g -std=c11 -fno-common -Wall -Wmissing-declarations -Werror -Wformat-signedness -W -I/nix/store/4fp8h32qb3w5rry9p21pjmdfkw61nf86-rtl-sdr-0.8.0/include/ -I/nix/store/3vri99bdv005qxl3anv8k38q39lhrmjb-libusb-1.0.26-dev/include/libusb-1.0 -I/nix/store/g7hpxgc3wb9wbbi4dgs43yifnzlxzvdv-libbladeRF-2.5.0/include/ -I/nix/store/d0ggl5v4rf9jicvgmnkp5662y66rsd76-hackrf-2023.01.1/include -I/nix/store/d0ggl5v4rf9jicvgmnkp5662y66rsd76-hackrf-2023.01.1/include/libhackrf -I/nix/store/3vri99bdv005qxl3anv8k38q39lhrmjb-libusb-1.0.26-dev/include/libusb-1.0 -c dump1090.c -o dump1090.o
dump1090> error: unknown warning option '-Wformat-signedness' [-Werror,-Wunknown-warning-option]
dump1090> make: *** [Makefile:223: dump1090.o] Error 1
```
