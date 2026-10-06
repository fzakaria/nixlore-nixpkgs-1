From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Tue, 06 Oct 2026 12:15:50 +0000
Message-ID: <371092.rc4195096851@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc4112405810@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc4112405810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r4195096851
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/add-mlibc-libc.patch b/pkgs/development/compilers/gcc/patches/add-mlibc-libc.patch
> @@ -0,0 +1,124 @@
> [...]
> + #else
> + #error "Unsupported DEFAULT_LIBC"
> + #endif /* DEFAULT_LIBC */
> +@@ -100,18 +108,23 @@ see the files COPYING3 and COPYING.RUNTIME respectively.  If not, see
> + #define MUSL_DYNAMIC_LINKER64 "/dev/null"
> + #define MUSL_DYNAMIC_LINKERX32 "/dev/null"
> +
> ++#define MLIBC_DYNAMIC_LINKER "/usr/lib/ld-linux-mlibc.so"

apparently one of the headers that was supposed to be patched was missed so I fixed that
