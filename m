From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Tue, 06 Oct 2026 12:15:27 +0000
Message-ID: <371092.rc4195093640@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc4112405811@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc4112405811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r4195093640
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/add-mlibc-libc.patch b/pkgs/development/compilers/gcc/patches/add-mlibc-libc.patch
> @@ -0,0 +1,124 @@
> [...]
> + #elif DEFAULT_LIBC == LIBC_MUSL
> +-#define CHOOSE_DYNAMIC_LINKER(G, U, B, M) \
> +-  CHOOSE_DYNAMIC_LINKER1 ("mmusl", "mglibc", "muclibc", "mbionic", M, G, U, B)
> ++#define CHOOSE_DYNAMIC_LINKER(G, U, B, MU, ML) \
> ++  CHOOSE_DYNAMIC_LINKER1 ("mmusl", "mglibc", "muclibc", "mbionic", "mmlibc", MU, G, U, B, ML)
> ++#elif DEFAULT_LIBC == LIBC_MLIBC
> ++#define CHOOSE_DYNAMIC_LINKER(G, U, B, MU, ML) \
> ++  CHOOSE_DYNAMIC_LINKER1 ("mmlibc", "mmusl", "mglibc", "muclibc", "mbionic", ML, G, U, B, MU)

fixed
