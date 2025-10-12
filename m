From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fio: enable nbd engine
Date: Sun, 12 Oct 2025 20:10:27 +0000
Message-ID: <424491.r3329516352@nixpkgs.nixlore.dev>
In-Reply-To: <424491@nixpkgs.nixlore.dev>
References: <424491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424491#pullrequestreview-3329516352
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This adds a lot of library dependencies, you may want to consider a `withLibnbd ? true,` argument to make it easier for people to disable this, similar to the existing `withGnuplot`.  Feel free to ignore this, I don't feel strongly about it.

Before:

```
	linux-vdso.so.1 (0x00007fe80d4a2000)
	libz.so.1 => /nix/store/vx438ll7xvv9q5ns8mqpphsg2dxg9yi9-zlib-1.3.1/lib/libz.so.1 (0x00007fe80d47c000)
	libm.so.6 => /nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libm.so.6 (0x00007fe80d394000)
	libmvec.so.1 => /nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libmvec.so.1 (0x00007fe80d29b000)
	libaio.so.1 => /nix/store/vcbg5br40axk9rm07ikzfd9zf26mwn54-libaio-0.3.113/lib/libaio.so.1 (0x00007fe80d296000)
	libpthread.so.0 => /nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libpthread.so.0 (0x00007fe80d291000)
	libdl.so.2 => /nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libdl.so.2 (0x00007fe80d28a000)
	libc.so.6 => /nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libc.so.6 (0x00007fe80d081000)
	/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/ld-linux-x86-64.so.2 => /nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007fe80d4a4000)
```

After:

```
	linux-vdso.so.1 (0x00007f8c7b2a7000)
	libz.so.1 => /nix/store/vx438ll7xvv9q5ns8mqpphsg2dxg9yi9-zlib-1.3.1/lib/libz.so.1 (0x00007f8c7b281000)
	libm.so.6 => /nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libm.so.6 (0x00007f8c7b199000)
	libmvec.so.1 => /nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libmvec.so.1 (0x00007f8c7b0a0000)
	libaio.so.1 => /nix/store/vcbg5br40axk9rm07ikzfd9zf26mwn54-libaio-0.3.113/lib/libaio.so.1 (0x00007f8c7b09b000)
	libpthread.so.0 => /nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libpthread.so.0 (0x00007f8c7b094000)
	libdl.so.2 => /nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libdl.so.2 (0x00007f8c7b08f000)
	libnbd.so.0 => /nix/store/03k5c2781v48lgcqx360lhn7gmgqc1mc-libnbd-1.22.1/lib/libnbd.so.0 (0x00007f8c7b045000)
	libc.so.6 => /nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libc.so.6 (0x00007f8c7ae3c000)
	/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/ld-linux-x86-64.so.2 => /nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007f8c7b2a9000)
	libgnutls.so.30 => /nix/store/lra1pyv1hgpda9lpv2yhd0y204khksxh-gnutls-3.8.9/lib/libgnutls.so.30 (0x00007f8c7ac0a000)
	libxml2.so.16 => /nix/store/izqbxvpsxw8b4r4arhlbkm48s3ghbddg-libxml2-2.14.3/lib/libxml2.so.16 (0x00007f8c7aabb000)
	libp11-kit.so.0 => /nix/store/xiqwsqh0v186c3gh86wqisnn3fwd4jw9-p11-kit-0.25.5/lib/libp11-kit.so.0 (0x00007f8c7a90c000)
	libidn2.so.0 => /nix/store/ncdwsrgq6n6161l433m4x34057zq0hhf-libidn2-2.3.8/lib/libidn2.so.0 (0x00007f8c7a8db000)
	libunistring.so.5 => /nix/store/vm18dxfa5v7y3linrg1x1q9wx41bkxwf-libunistring-1.3/lib/libunistring.so.5 (0x00007f8c7a6f0000)
	libtasn1.so.6 => /nix/store/2q56iahyx3ylqxnaajz44gl6ahp03n40-libtasn1-4.20.0/lib/libtasn1.so.6 (0x00007f8c7a6d7000)
	libhogweed.so.6 => /nix/store/yh62nh4apdbvkvrb7fcmra4ib0c12rz0-nettle-3.10.1/lib/libhogweed.so.6 (0x00007f8c7a68b000)
	libnettle.so.8 => /nix/store/yh62nh4apdbvkvrb7fcmra4ib0c12rz0-nettle-3.10.1/lib/libnettle.so.8 (0x00007f8c7a634000)
	libgmp.so.10 => /nix/store/rjrbz8d77idacc0c1sfrdyr8zqxd5fv7-gmp-with-cxx-6.3.0/lib/libgmp.so.10 (0x00007f8c7a589000)
	libffi.so.8 => /nix/store/7z237vs2wrvc7235b42naip3z9288mh6-libffi-3.4.8/lib/libffi.so.8 (0x00007f8c7a578000)
```

Reviewed-by: newAM <newAM@users.noreply.github.com>
