From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epson-escpr2: `File "/nix/store/...-cups-progs/lib/cups/filter/epson-escpr-wrapper2" not available: No such file or directory`
Date: Fri, 11 Apr 2025 17:19:30 +0000
Message-ID: <394969.c2797538258@nixpkgs.nixlore.dev>
In-Reply-To: <394969@nixpkgs.nixlore.dev>
References: <394969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394969#issuecomment-2797538258
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please ldd the wrapper script for me?

The output should be similar to 
```
❯ ldd /nix/store/xmh3az37r4lsvr2l39rnsf6j5h9pql28-epson-inkjet-printer-escpr2-1.2.28/lib/cups/filter/epson-escpr-wrapper2
        linux-vdso.so.1 (0x00007fb1b2fcc000)
        libpthread.so.0 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libpthread.so.0 (0x00007fb1b2fc1000)
        libm.so.6 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libm.so.6 (0x00007fb1b2ed8000)
        libcupsimage.so.2 => /nix/store/70f2n4nda8jkqw7mxw6cij74i7v433nb-cups-2.4.11-lib/lib/libcupsimage.so.2 (0x00007fb1b2ed3000)
        libcups.so.2 => /nix/store/70f2n4nda8jkqw7mxw6cij74i7v433nb-cups-2.4.11-lib/lib/libcups.so.2 (0x00007fb1b2e45000)
        libc.so.6 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libc.so.6 (0x00007fb1b2c3f000)
        /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/ld-linux-x86-64.so.2 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007fb1b2fce000)
        libavahi-common.so.3 => /nix/store/l4ng5cmvf3wp03q96qxl1ablwsbplxzc-avahi-0.8/lib/libavahi-common.so.3 (0x00007fb1b2c2e000)
        libavahi-client.so.3 => /nix/store/l4ng5cmvf3wp03q96qxl1ablwsbplxzc-avahi-0.8/lib/libavahi-client.so.3 (0x00007fb1b2c1a000)
        libgnutls.so.30 => /nix/store/rxph0va3ibmp57dvk1ym5lzlp9ck2hh8-gnutls-3.8.9/lib/libgnutls.so.30 (0x00007fb1b29ea000)
        libz.so.1 => /nix/store/xijpnhg8mg0g4lahwrxdwylpcq7249gc-zlib-1.3.1/lib/libz.so.1 (0x00007fb1b29cb000)
        libssp.so.0 => /nix/store/ik84lbv5jvjm1xxvdl8mhg52ry3xycvm-gcc-14-20241116-lib/lib/libssp.so.0 (0x00007fb1b29c4000)
        libdbus-1.so.3 => /nix/store/25530szazsn249fjh6mhd0pr43paa3hq-dbus-1.14.10-lib/lib/libdbus-1.so.3 (0x00007fb1b296b000)
        libdl.so.2 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libdl.so.2 (0x00007fb1b2966000)
        libp11-kit.so.0 => /nix/store/agqjld656f801gc27siikvvsv9q2r5cj-p11-kit-0.25.5/lib/libp11-kit.so.0 (0x00007fb1b27c3000)
        libidn2.so.0 => /nix/store/y2xxdhhjy2l5mgpm3d0rw2wxmpd61my4-libidn2-2.3.7/lib/libidn2.so.0 (0x00007fb1b2792000)
        libunistring.so.5 => /nix/store/nj19yxkqf0iqjqn4x6dbglsvqk5bgsbs-libunistring-1.3/lib/libunistring.so.5 (0x00007fb1b25a7000)
        libtasn1.so.6 => /nix/store/5al86359smx17kbsnki2qkiv5i8hw8n8-libtasn1-4.20.0/lib/libtasn1.so.6 (0x00007fb1b2591000)
        libhogweed.so.6 => /nix/store/c2wvni2zlkz3qaxixcplwy4cdrvxl991-nettle-3.10.1/lib/libhogweed.so.6 (0x00007fb1b2545000)
        libnettle.so.8 => /nix/store/c2wvni2zlkz3qaxixcplwy4cdrvxl991-nettle-3.10.1/lib/libnettle.so.8 (0x00007fb1b24ec000)
        libgmp.so.10 => /nix/store/h89gh873zcsfjjp7w0f2mw357np32br7-gmp-with-cxx-6.3.0/lib/libgmp.so.10 (0x00007fb1b2441000)
        libsystemd.so.0 => /nix/store/9jpnvdzzf5qlibawrqnlgm03l41k332a-systemd-minimal-257.3/lib/libsystemd.so.0 (0x00007fb1b22ed000)
        libffi.so.8 => /nix/store/k9hqqrqws9jsvl1ip8890nrsgavn3kyb-libffi-3.4.6/lib/libffi.so.8 (0x00007fb1b22dc000)
        libcap.so.2 => /nix/store/i20j88gykyv6m9bifcbmhjslxi3bl098-libcap-2.74-lib/lib/libcap.so.2 (0x00007fb1b22cd000)
```

ill try to downgrade my notebook to 24.11 the weekend and will try to reproduce with that. 
I found few similar issues on a google search but didnt find any reasonable solution.
