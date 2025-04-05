From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: drop lzip and lzo dependencies
Date: Sat, 05 Apr 2025 16:13:44 +0000
Message-ID: <396356.c2780887059@nixpkgs.nixlore.dev>
In-Reply-To: <396356@nixpkgs.nixlore.dev>
References: <396356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396356#issuecomment-2780887059
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That command shows a derivation. I don't think that has to do anything with the result, runtime dependencies, etc. It's derivation before attempting to build.

Nono. What i mean, following repro:
```
$ nix eval nixpkgs#gnutls
«derivation /nix/store/qsb20k8l2nlldadxzvc8h18s8g1c44dv-gnutls-3.8.9.drv»
$ nix derivation show /nix/store/qsb20k8l2nlldadxzvc8h18s8g1c44dv-gnutls-3.8.9.drv
{
...
 "inputDrvs": {
  ...
    "/nix/store/lajcx1c835m8sn7fx50wq1kghh9jz04g-libidn2-2.3.7.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "dev"
        ]
      }
    ...
    }
  ...
  }
    "outputs": {
      ...
      "out": {
        "path": "/nix/store/rxph0va3ibmp57dvk1ym5lzlp9ck2hh8-gnutls-3.8.9"
      }
    }
    ...
}
$ nix derivation show /nix/store/lajcx1c835m8sn7fx50wq1kghh9jz04g-libidn2-2.3.7.drv
{
  ...
  "outputs": {
      "bin": {
        "path": "/nix/store/07rgldq5cy0w1w1gvmznxmhwqwrp5jkm-libidn2-2.3.7-bin"
      },
      "dev": {
        "path": "/nix/store/ipbsnzl79hgl1z4dw4drbid32mryf6i4-libidn2-2.3.7-dev"
      },
      "out": {
        "path": "/nix/store/l8z0hmdz19g7k2jrv57qzj5hx6lv27x6-libidn2-2.3.7"
      }
    }
    ...
}
$ ldd /nix/store/rxph0va3ibmp57dvk1ym5lzlp9ck2hh8-gnutls-3.8.9/lib/libgnutls.so.30.40.3
	linux-vdso.so.1 (0x00007ffff7fc3000)
	libz.so.1 => /nix/store/xijpnhg8mg0g4lahwrxdwylpcq7249gc-zlib-1.3.1/lib/libz.so.1 (0x00007ffff7d6e000)
	libp11-kit.so.0 => /nix/store/agqjld656f801gc27siikvvsv9q2r5cj-p11-kit-0.25.5/lib/libp11-kit.so.0 (0x00007ffff7bcd000)
	libidn2.so.0 => /nix/store/y2xxdhhjy2l5mgpm3d0rw2wxmpd61my4-libidn2-2.3.7/lib/libidn2.so.0 (0x00007ffff7b9c000)
	libunistring.so.5 => /nix/store/nj19yxkqf0iqjqn4x6dbglsvqk5bgsbs-libunistring-1.3/lib/libunistring.so.5 (0x00007ffff79af000)
	libdl.so.2 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libdl.so.2 (0x00007ffff79aa000)
	libtasn1.so.6 => /nix/store/5al86359smx17kbsnki2qkiv5i8hw8n8-libtasn1-4.20.0/lib/libtasn1.so.6 (0x00007ffff7994000)
	libhogweed.so.6 => /nix/store/c2wvni2zlkz3qaxixcplwy4cdrvxl991-nettle-3.10.1/lib/libhogweed.so.6 (0x00007ffff7948000)
	libnettle.so.8 => /nix/store/c2wvni2zlkz3qaxixcplwy4cdrvxl991-nettle-3.10.1/lib/libnettle.so.8 (0x00007ffff78f1000)
	libgmp.so.10 => /nix/store/h89gh873zcsfjjp7w0f2mw357np32br7-gmp-with-cxx-6.3.0/lib/libgmp.so.10 (0x00007ffff7846000)
	libc.so.6 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libc.so.6 (0x00007ffff763e000)
	/nix/store/cmpyglinc9xl9pr4ymx8akl286ygl64x-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007ffff7fc5000)
	libffi.so.8 => /nix/store/k9hqqrqws9jsvl1ip8890nrsgavn3kyb-libffi-3.4.6/lib/libffi.so.8 (0x00007ffff762d000)
```

specifically comparing the output of `gnutls` against the outputs of `libidn2`
