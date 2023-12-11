From: "hgmich" <hgmich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gerbil 0.18 cannot produce working executables on macOS
Date: Mon, 11 Dec 2023 03:04:52 +0000
Message-ID: <272967.c1849251855@nixpkgs.nixlore.dev>
In-Reply-To: <272967@nixpkgs.nixlore.dev>
References: <272967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272967#issuecomment-1849251855
X-GitHub-Login: hgmich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On further testing, the exact same flake builds correctly on aarch64-linux:
```console
cepheus@lima-debian-12:~/hello-world$ ldd $(which hello)
	linux-vdso.so.1 (0x0000fffff7ffb000)
	libgerbil.so => /nix/store/28p1h0xnxr6y0a1qzg4r43bgv7irviv4-gerbil-0.18/gerbil/v0.18/lib/libgerbil.so (0x0000fffff6190000)
	libgambit.so => /nix/store/28p1h0xnxr6y0a1qzg4r43bgv7irviv4-gerbil-0.18/gerbil/v0.18/lib/libgambit.so (0x0000fffff5970000)
	libdl.so.2 => /nix/store/cv8mfy5wdfwfw4iwhdlkl4ddy8apl667-glibc-2.38-27/lib/libdl.so.2 (0x0000fffff5940000)
	libm.so.6 => /nix/store/cv8mfy5wdfwfw4iwhdlkl4ddy8apl667-glibc-2.38-27/lib/libm.so.6 (0x0000fffff5890000)
	libz.so.1 => /nix/store/s07pkwgpf7gdsz9m66vxyx4fbd0879vg-zlib-1.3/lib/libz.so.1 (0x0000fffff5850000)
	libssl.so.3 => /nix/store/81b6msp3w1dskfjmvlk0s0ifn7q66bkw-openssl-3.0.12/lib/libssl.so.3 (0x0000fffff5790000)
	libcrypto.so.3 => /nix/store/81b6msp3w1dskfjmvlk0s0ifn7q66bkw-openssl-3.0.12/lib/libcrypto.so.3 (0x0000fffff5350000)
	libsqlite3.so.0 => /nix/store/i57xb0i0p94sz6jxhbc0vdd8amnakayl-sqlite-3.43.2/lib/libsqlite3.so.0 (0x0000fffff51e0000)
	libc.so.6 => /nix/store/cv8mfy5wdfwfw4iwhdlkl4ddy8apl667-glibc-2.38-27/lib/libc.so.6 (0x0000fffff5030000)
	/nix/store/cv8mfy5wdfwfw4iwhdlkl4ddy8apl667-glibc-2.38-27/lib/ld-linux-aarch64.so.1 (0x0000fffff7fbe000)
	libpthread.so.0 => /nix/store/cv8mfy5wdfwfw4iwhdlkl4ddy8apl667-glibc-2.38-27/lib/libpthread.so.0 (0x0000fffff5000000)
```

It seems this issue is specific to building under macOS - I'll revise the report to reflect that.
