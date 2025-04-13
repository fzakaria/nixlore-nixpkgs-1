From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git: possible license violation
Date: Sun, 13 Apr 2025 23:23:18 +0000
Message-ID: <398464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398464
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `git` package currently links against `openssl` (see below), but this might be in violation of git's license (see https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1094969). This might still be fine, depending on whether the system library exception applies. I might also be misinterpreting the entire thing (I am not a lawyer, and none of this is legal advice). At this point, it might be worth just waiting to see how it plays out for Debian, especially since git's default behavior (see its `./configure --help`) is to use openssl.

Dynamic links
`git-remote-http` links against openssl's `libssl.so.3 ` both directly and through libcurl.
```
$ ldd /nix/store/lqx2rv26sdndpa2vyy2vxsahj03km69z-git-2.48.1/libexec/git-core/git-remote-http 
	linux-vdso.so.1 (0x00007fafb00b1000)
	libcurl.so.4 => /nix/store/l6hzv5ms9fi7mx2j3xh0i42anyjcgpp8-curl-8.12.1/lib/libcurl.so.4 (0x00007fafaffd6000)
	libexpat.so.1 => /nix/store/spb4xrswkigavjyhri271xqfzhazxgar-expat-2.6.4/lib/libexpat.so.1 (0x00007fafaffa9000)
	libpcre2-8.so.0 => /nix/store/gd0nqxbn5nz4as2pbkkr0xb753j4b2b9-pcre2-10.44/lib/libpcre2-8.so.0 (0x00007fafaff06000)
	libz.so.1 => /nix/store/xijpnhg8mg0g4lahwrxdwylpcq7249gc-zlib-1.3.1/lib/libz.so.1 (0x00007fafafee7000)
	librt.so.1 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/librt.so.1 (0x00007fafafee0000)
	libgcc_s.so.1 => /nix/store/ik84lbv5jvjm1xxvdl8mhg52ry3xycvm-gcc-14-20241116-lib/lib/libgcc_s.so.1 (0x00007fafafeb2000)
	libc.so.6 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libc.so.6 (0x00007fafafc00000)
	libnghttp2.so.14 => /nix/store/qfkd5kkkr4n7rd3gl5njhfbmlgf3cz3q-nghttp2-1.64.0-lib/lib/libnghttp2.so.14 (0x00007fafafe7e000)
	libidn2.so.0 => /nix/store/y2xxdhhjy2l5mgpm3d0rw2wxmpd61my4-libidn2-2.3.7/lib/libidn2.so.0 (0x00007fafafe4d000)
	libssh2.so.1 => /nix/store/xdl4pp0fvpliyzvl6gqvk2xyb3xg4n4h-libssh2-1.11.1/lib/libssh2.so.1 (0x00007fafafbb6000)
	libpsl.so.5 => /nix/store/0d4hjqfgsdchamwyfjbs3fjmycv9a5m0-libpsl-0.21.5/lib/libpsl.so.5 (0x00007fafafe39000)
	libssl.so.3 => /nix/store/954l60hahqvr0hbs7ww6lmgkxvk8akdf-openssl-3.4.1/lib/libssl.so.3 (0x00007fafafaa8000)
	libcrypto.so.3 => /nix/store/954l60hahqvr0hbs7ww6lmgkxvk8akdf-openssl-3.4.1/lib/libcrypto.so.3 (0x00007fafaf400000)
	libgssapi_krb5.so.2 => /nix/store/3pj3d23p8k1wqgs26fjnwhh7cj5bg2c2-krb5-1.21.3-lib/lib/libgssapi_krb5.so.2 (0x00007fafafa51000)
	libzstd.so.1 => /nix/store/wy0slah6yvchgra8nhp6vgrqa6ay72cq-zstd-1.5.6/lib/libzstd.so.1 (0x00007fafaf32c000)
	libbrotlidec.so.1 => /nix/store/ka86qsp50hdljs1qmn888yw1s75grxac-brotli-1.1.0-lib/lib/libbrotlidec.so.1 (0x00007fafafe28000)
	libm.so.6 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libm.so.6 (0x00007fafaf243000)
	/nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/ld-linux-x86-64.so.2 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007fafb00b3000)
	libunistring.so.5 => /nix/store/nj19yxkqf0iqjqn4x6dbglsvqk5bgsbs-libunistring-1.3/lib/libunistring.so.5 (0x00007fafaf058000)
	libdl.so.2 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libdl.so.2 (0x00007fafafe21000)
	libpthread.so.0 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libpthread.so.0 (0x00007fafafe1c000)
	libkrb5.so.3 => /nix/store/3pj3d23p8k1wqgs26fjnwhh7cj5bg2c2-krb5-1.21.3-lib/lib/libkrb5.so.3 (0x00007fafaef7d000)
	libk5crypto.so.3 => /nix/store/3pj3d23p8k1wqgs26fjnwhh7cj5bg2c2-krb5-1.21.3-lib/lib/libk5crypto.so.3 (0x00007fafafa21000)
	libcom_err.so.3 => /nix/store/3pj3d23p8k1wqgs26fjnwhh7cj5bg2c2-krb5-1.21.3-lib/lib/libcom_err.so.3 (0x00007fafafe13000)
	libkrb5support.so.0 => /nix/store/3pj3d23p8k1wqgs26fjnwhh7cj5bg2c2-krb5-1.21.3-lib/lib/libkrb5support.so.0 (0x00007fafafa13000)
	libkeyutils.so.1 => /nix/store/y7w4wvxw4l297laddc396fmf5j12x55p-keyutils-1.6.3-lib/lib/libkeyutils.so.1 (0x00007fafafe0c000)
	libresolv.so.2 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libresolv.so.2 (0x00007fafafa01000)
	libbrotlicommon.so.1 => /nix/store/ka86qsp50hdljs1qmn888yw1s75grxac-brotli-1.1.0-lib/lib/libbrotlicommon.so.1 (0x00007fafaf9de000)
$ ldd /nix/store/l6hzv5ms9fi7mx2j3xh0i42anyjcgpp8-curl-8.12.1/lib/libcurl.so.4
	linux-vdso.so.1 (0x00007f96358b8000)
	libnghttp2.so.14 => /nix/store/qfkd5kkkr4n7rd3gl5njhfbmlgf3cz3q-nghttp2-1.64.0-lib/lib/libnghttp2.so.14 (0x00007f96357ab000)
	libidn2.so.0 => /nix/store/y2xxdhhjy2l5mgpm3d0rw2wxmpd61my4-libidn2-2.3.7/lib/libidn2.so.0 (0x00007f963577a000)
	libssh2.so.1 => /nix/store/xdl4pp0fvpliyzvl6gqvk2xyb3xg4n4h-libssh2-1.11.1/lib/libssh2.so.1 (0x00007f9635730000)
	libpsl.so.5 => /nix/store/0d4hjqfgsdchamwyfjbs3fjmycv9a5m0-libpsl-0.21.5/lib/libpsl.so.5 (0x00007f963571a000)
	libssl.so.3 => /nix/store/954l60hahqvr0hbs7ww6lmgkxvk8akdf-openssl-3.4.1/lib/libssl.so.3 (0x00007f963560c000)
	libcrypto.so.3 => /nix/store/954l60hahqvr0hbs7ww6lmgkxvk8akdf-openssl-3.4.1/lib/libcrypto.so.3 (0x00007f9635000000)
	libgssapi_krb5.so.2 => /nix/store/3pj3d23p8k1wqgs26fjnwhh7cj5bg2c2-krb5-1.21.3-lib/lib/libgssapi_krb5.so.2 (0x00007f96355b5000)
	libzstd.so.1 => /nix/store/wy0slah6yvchgra8nhp6vgrqa6ay72cq-zstd-1.5.6/lib/libzstd.so.1 (0x00007f9634f2c000)
	libbrotlidec.so.1 => /nix/store/ka86qsp50hdljs1qmn888yw1s75grxac-brotli-1.1.0-lib/lib/libbrotlidec.so.1 (0x00007f9634f1d000)
	libz.so.1 => /nix/store/xijpnhg8mg0g4lahwrxdwylpcq7249gc-zlib-1.3.1/lib/libz.so.1 (0x00007f9634efe000)
	libc.so.6 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libc.so.6 (0x00007f9634c00000)
	libunistring.so.5 => /nix/store/nj19yxkqf0iqjqn4x6dbglsvqk5bgsbs-libunistring-1.3/lib/libunistring.so.5 (0x00007f9634a15000)
	libdl.so.2 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libdl.so.2 (0x00007f9634ef9000)
	libpthread.so.0 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libpthread.so.0 (0x00007f9634ef4000)
	libkrb5.so.3 => /nix/store/3pj3d23p8k1wqgs26fjnwhh7cj5bg2c2-krb5-1.21.3-lib/lib/libkrb5.so.3 (0x00007f9634e19000)
	libk5crypto.so.3 => /nix/store/3pj3d23p8k1wqgs26fjnwhh7cj5bg2c2-krb5-1.21.3-lib/lib/libk5crypto.so.3 (0x00007f96349e5000)
	libcom_err.so.3 => /nix/store/3pj3d23p8k1wqgs26fjnwhh7cj5bg2c2-krb5-1.21.3-lib/lib/libcom_err.so.3 (0x00007f9634e12000)
	libkrb5support.so.0 => /nix/store/3pj3d23p8k1wqgs26fjnwhh7cj5bg2c2-krb5-1.21.3-lib/lib/libkrb5support.so.0 (0x00007f96349d7000)
	libkeyutils.so.1 => /nix/store/y7w4wvxw4l297laddc396fmf5j12x55p-keyutils-1.6.3-lib/lib/libkeyutils.so.1 (0x00007f9634e0b000)
	libresolv.so.2 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libresolv.so.2 (0x00007f96349c5000)
	libm.so.6 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libm.so.6 (0x00007f96348dc000)
	libbrotlicommon.so.1 => /nix/store/ka86qsp50hdljs1qmn888yw1s75grxac-brotli-1.1.0-lib/lib/libbrotlicommon.so.1 (0x00007f96348b9000)
	/nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007f96358ba000)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/398464
