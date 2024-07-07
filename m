From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hplip: 3.23.8 -> 3.24.4, fix dependencies
Date: Sun, 07 Jul 2024 09:28:09 +0000
Message-ID: <325178.c2212384929@nixpkgs.nixlore.dev>
In-Reply-To: <325178@nixpkgs.nixlore.dev>
References: <325178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325178#issuecomment-2212384929
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed I still had an old base branch with Python 3.11, and of course it still doesn't build against 3.12 (failed to eval before):
```
hplip> libtool: compile:  gcc "-DPACKAGE_NAME=\"HP Linux Imaging and Printing\"" -DPACKAGE_TARNAME=\"hplip\" -DPACKAGE_VERSION=\"3.24.4\" "-DPACKAGE_STRING=\"HP Linux Imaging and Printing 3.24.4\"" -DPACKAGE_BUGREPORT=\"3.24.4\" -DPACKAGE_URL=\"\" -DPACKAGE=\"hplip\" -DVERSION=\"3.24.4\" -DHAVE_STDIO_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DSTDC_HEADERS=1 -DHAVE_DLFCN_H=1 -DLT_OBJDIR=\".libs/\" -DHAVE_LIBDL=1 -DHAVE_PTHREAD_H=1 -DHAVE_JPEGLIB_H=1 -DHAVE_UINT32_T=1 -DHAVE_LIBHPIP=1 -DHAVE_LIBHPIP=1 -DDISABLE_IMAGEPROCESSOR=1 -DHAVE_LIBCRYPTO=1 -DHAVE_LIBNETSNMP=1 -DHAVE_NET_SNMP_NET_SNMP_CONFIG_H=1 -DHAVE_LIBAVAHI=1 -DHAVE_LIBAVAHI_CLIENT=1 -DHAVE_LIBAVAHI_COMMON=1 -DHAVE_AVAHI_CLIENT_CLIENT_H=1 -DHAVE_AVAHI_COMMON_MALLOC_H=1 -DHAVE_CUPS_CUPS_H=1 -DHAVE_LIBUSB_1_0_LIBUSB_H=1 -DHAVE_PYTHON3_12_PYTHON_H=1 -DHAVE_DBUS=1 -I. -Iip -Iio/hpmud -Iscan/sane -Iprnt/hpijs -Icommon/ -I -Iprotocol/discovery -I/nix/store/00a8vfaapyibrfs2ir8py4aj5b4n5vqa-libusb-1.0.27-dev/include/libusb-1.0 -DCONFDIR=\"/nix/store/1wh3p3chc6l1xmds0xpk83fmc9sw4pib-hplip-3.24.4/etc/hp\" -c io/mudext/hpmudext.c  -fPIC -DPIC -o .libs/hpmudext_la-hpmudext.o
hplip> io/mudext/hpmudext.c:28:10: fatal error: Python.h: No such file or directory
hplip>    28 | #include <Python.h>
hplip>       |          ^~~~~~~~~~
hplip> compilation terminated.
```
