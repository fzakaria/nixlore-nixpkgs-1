From: "N-R-K" <N-R-K@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/14]_u-config:_0.33.1_=E2=86=92_0.34.0?=
Date: Sun, 06 Apr 2025 20:42:13 +0000
Message-ID: <396618.rc2030265359@nixpkgs.nixlore.dev>
In-Reply-To: <396618.patch.2eb1e8a66d78@nixpkgs.nixlore.dev>
References: <396618@nixpkgs.nixlore.dev> <396618.patch.2eb1e8a66d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396618#discussion_r2030265359
X-GitHub-Login: N-R-K
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/u-/u-config-unwrapped/package.nix b/pkgs/by-name/u-/u-config-unwrapped/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +        "-fno-asynchronous-unwind-tables"
> +        "-static"
> +        "-nostdlib"
> +        "-Wl,--gc-sections"
> +      ]
> +      ++ optionals (stdenv.cc.isGNU) [
> +        # avoid generating calls to memset() and memcpy()
> +        "-fno-tree-loop-distribute-patterns"

I won't bore you with the details (see https://github.com/skeeto/u-config/issues/3 & https://github.com/llvm/llvm-project/issues/63232 if interested), but gcc and clang both expect memcpy, memmove, memset and memcmp to be present [even on `-ffreestanding` builds](https://gcc.gnu.org/onlinedocs/gcc/Standards.html#C-Language). And trying to stop them from generating such calls is fragile.

The most robust way to deal with this issue is to simply provide these definitions. The author of u-config also has [libmemory.c](https://github.com/skeeto/w64devkit/blob/master/src/libmemory.c) which exists in order to solve that problem for x86 and x64 platforms.

Since u-config currently only has nolibc build for x86 and x64 anyways, you can use `libmemory.c`. But if there's other arch added in the future (someone showed [interest in `aarch64`](https://github.com/skeeto/u-config/issues/7#issuecomment-2742150799)) then you'd need something more generic.

I locally use this file [mem.c](https://github.com/user-attachments/files/19623416/mem.c.txt) for that purpose. With some additional comments added (and some noise removed), this is roughly how my local ebuild looks like:

```sh
src_compile() {
	# main_posix.c is in `master`. use generic_main.c if using older tagged release
	local src="main_posix.c"
	local extraflags=""

	if use nolibc; then
		# TODO: i686
		[[ $(tc-arch) == amd64 ]] || die "arch is not amd64"
		src="main_linux_amd64.c mem.o"
		extraflags="-nostdlib -Wl,--gc-sections"
		extraflags+=" -fno-stack-protector" # needed for clang

		# NOTE: removes lto from {C,LD}FLAGS
		#
		# safety measure. may not be necessary. but could cause build
		# failures if the mem.o functions get inlined and then
		# "optimized" into libc calls.
		#
		# aside from mem.o, u-config uses no other translation unit,
		# so LTO is not very useful anyways.
		filter-lto

		edo $(tc-getCC) ${CFLAGS} -ffreestanding -fno-builtin \
			-c -o mem.o "${FILESDIR}/mem.c"
	fi

	edo $(tc-getCC) ${CFLAGS} -o u-config ${src} \
		-DPKG_CONFIG_LIBDIR=... \
		-DPKG_CONFIG_SYSTEM_INCLUDE_PATH=... \
		-DPKG_CONFIG_SYSTEM_LIBRARY_PATH=... \
		${LDFLAGS} ${extraflags}
}
```
