From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools: missing lib
Date: Mon, 16 Dec 2024 13:02:17 +0000
Message-ID: <365587.c2545577815@nixpkgs.nixlore.dev>
In-Reply-To: <365587@nixpkgs.nixlore.dev>
References: <365587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365587#issuecomment-2545577815
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can see : 

```
ldd ./result/bin/vmtoolsd
	linux-vdso.so.1 (0x00007f9bf530f000)
	libvmtools.so.0 => /nix/store/p299aik4cnfdsr5wznyrha5hm7nfslhj-open-vm-tools-12.5.0/lib/libvmtools.so.0 (0x00007f9bf5257000)
	libtirpc.so.3 => /nix/store/xgkyd282zq9gmkbgw5grjzwvmjayi6ma-libtirpc-1.3.5/lib/libtirpc.so.3 (0x00007f9bf5225000)
	librt.so.1 => /nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib/librt.so.1 (0x00007f9bf5220000)
	libcrypt.so.2 => /nix/store/sbc37bmgpzr7wvlbm9lgf4y6q6dyz40q-libxcrypt-4.4.36/lib/libcrypt.so.2 (0x00007f9bf51fc000)
	libpthread.so.0 => /nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib/libpthread.so.0 (0x00007f9bf51f5000)
	libc.so.6 => /nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib/libc.so.6 (0x00007f9bf4ffc000)
	libgmodule-2.0.so.0 => /nix/store/26hcp8h792wl0h52c5r94qakhvk6q717-glib-2.82.1/lib/libgmodule-2.0.so.0 (0x00007f9bf4ff5000)
	libgobject-2.0.so.0 => /nix/store/26hcp8h792wl0h52c5r94qakhvk6q717-glib-2.82.1/lib/libgobject-2.0.so.0 (0x00007f9bf4f91000)
	libgthread-2.0.so.0 => /nix/store/26hcp8h792wl0h52c5r94qakhvk6q717-glib-2.82.1/lib/libgthread-2.0.so.0 (0x00007f9bf4f8c000)
	libglib-2.0.so.0 => /nix/store/26hcp8h792wl0h52c5r94qakhvk6q717-glib-2.82.1/lib/libglib-2.0.so.0 (0x00007f9bf4e35000)
	/nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib/ld-linux-x86-64.so.2 => /nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib64/ld-linux-x86-64.so.2 (0x00007f9bf5311000)
	libgcc_s.so.1 => /nix/store/ybjcla5bhj8g1y84998pn4a2drfxybkv-gcc-13.3.0-lib/lib/libgcc_s.so.1 (0x00007f9bf4e10000)
	libgssapi_krb5.so.2 => /nix/store/g9hgzjcj9g7hw3c2pzgz271b1g1jgc4w-krb5-1.21.3-lib/lib/libgssapi_krb5.so.2 (0x00007f9bf4dba000)
	libkrb5.so.3 => /nix/store/g9hgzjcj9g7hw3c2pzgz271b1g1jgc4w-krb5-1.21.3-lib/lib/libkrb5.so.3 (0x00007f9bf4ce0000)
	libk5crypto.so.3 => /nix/store/g9hgzjcj9g7hw3c2pzgz271b1g1jgc4w-krb5-1.21.3-lib/lib/libk5crypto.so.3 (0x00007f9bf4cae000)
	libcom_err.so.3 => /nix/store/g9hgzjcj9g7hw3c2pzgz271b1g1jgc4w-krb5-1.21.3-lib/lib/libcom_err.so.3 (0x00007f9bf4ca7000)
	libffi.so.8 => /nix/store/lw7psn749bfn2nrn943jdh68hh2im8yl-libffi-3.4.6/lib/libffi.so.8 (0x00007f9bf4c96000)
	libpcre2-8.so.0 => /nix/store/gkj66hn5cyi3d761nmcdpj35ngv7h8ph-pcre2-10.44/lib/libpcre2-8.so.0 (0x00007f9bf4bf6000)
	libkrb5support.so.0 => /nix/store/g9hgzjcj9g7hw3c2pzgz271b1g1jgc4w-krb5-1.21.3-lib/lib/libkrb5support.so.0 (0x00007f9bf4be6000)
	libkeyutils.so.1 => /nix/store/ys6f20b4chzkmfh9ak0hjdp60l0g5abb-keyutils-1.6.3-lib/lib/libkeyutils.so.1 (0x00007f9bf4bdf000)
	libresolv.so.2 => /nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib/libresolv.so.2 (0x00007f9bf4bce000)
```

libpam is missing also you can see `--with-pam` is missing on the package.

**compiles without PAM support (disables vgauth)**

https://github.com/vmware/open-vm-tools/blob/739c5a2f4bfd4cdda491e6a6f6869d88c0bd6972/open-vm-tools/configure.ac#L641
