From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: drop uses of `libsoup_2_4` where possible
Date: Wed, 23 Apr 2025 12:58:25 +0000
Message-ID: <398783.c2824217426@nixpkgs.nixlore.dev>
In-Reply-To: <398783@nixpkgs.nixlore.dev>
References: <398783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398783#issuecomment-2824217426
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Webkitgtk_4_0 has a transient dep on libsoup_3 via geoclue2, which is kind of silly, so all of those are inherently conflicting libsoups and always were.

geoclue only uses libsoup_3 in the [daemon](https://gitlab.freedesktop.org/search?search=geoclue_deps&nav_source=navbar&project_id=35&group_id=1200&search_code=true&repository_ref=master). webkitgtk uses the library, which does not use libsoup so it cannot leak it:

```ShellSession
$ ldd $(nix-build -A geoclue2.out)/lib/libgeoclue-2.so
	linux-vdso.so.1 (0x00007f438f951000)
	libglib-2.0.so.0 => /nix/store/vi9n40g3814x3f7sqnc3jvmrhr4n3ij9-glib-2.82.5/lib/libglib-2.0.so.0 (0x00007f438f7d3000)
	libgio-2.0.so.0 => /nix/store/vi9n40g3814x3f7sqnc3jvmrhr4n3ij9-glib-2.82.5/lib/libgio-2.0.so.0 (0x00007f438f400000)
	libgobject-2.0.so.0 => /nix/store/vi9n40g3814x3f7sqnc3jvmrhr4n3ij9-glib-2.82.5/lib/libgobject-2.0.so.0 (0x00007f438f76e000)
	libc.so.6 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libc.so.6 (0x00007f438f000000)
	libpcre2-8.so.0 => /nix/store/gd0nqxbn5nz4as2pbkkr0xb753j4b2b9-pcre2-10.44/lib/libpcre2-8.so.0 (0x00007f438f6c9000)
	libgmodule-2.0.so.0 => /nix/store/vi9n40g3814x3f7sqnc3jvmrhr4n3ij9-glib-2.82.5/lib/libgmodule-2.0.so.0 (0x00007f438f6c2000)
	libz.so.1 => /nix/store/xijpnhg8mg0g4lahwrxdwylpcq7249gc-zlib-1.3.1/lib/libz.so.1 (0x00007f438f6a3000)
	libmount.so.1 => /nix/store/bd12z7swxj5kzqw9m1gf99d6v570h0b3-util-linux-minimal-2.40.4-lib/lib/libmount.so.1 (0x00007f438f62e000)
	libselinux.so.1 => /nix/store/szpy4jwrsmpd8m0ynvsagi7d2w4szxa8-libselinux-3.8/lib/libselinux.so.1 (0x00007f438f3ca000)
	libffi.so.8 => /nix/store/k9hqqrqws9jsvl1ip8890nrsgavn3kyb-libffi-3.4.6/lib/libffi.so.8 (0x00007f438f61b000)
	/nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007f438f953000)
	libblkid.so.1 => /nix/store/bd12z7swxj5kzqw9m1gf99d6v570h0b3-util-linux-minimal-2.40.4-lib/lib/libblkid.so.1 (0x00007f438f368000)
	libdl.so.2 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libdl.so.2 (0x00007f438f616000)
```
