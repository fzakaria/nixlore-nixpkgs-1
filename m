From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: atf
Date: Wed, 04 Jun 2025 19:28:29 +0000
Message-ID: <413910.c2941192180@nixpkgs.nixlore.dev>
In-Reply-To: <413910@nixpkgs.nixlore.dev>
References: <413910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413910#issuecomment-2941192180
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact I can reproduce the issue with a simple `nix-shell -p pkgsStatic.atf`, even from Linux:

```
checking whether x86_64-unknown-linux-musl-gcc supports -Wpointer-arith... yes
checking whether x86_64-unknown-linux-musl-gcc supports -Wredundant-decls... yes
checking whether x86_64-unknown-linux-musl-gcc supports -Wreturn-type... yes
checking whether x86_64-unknown-linux-musl-gcc supports -Wshadow... yes
checking whether x86_64-unknown-linux-musl-gcc supports -Wsign-compare... yes
checking whether x86_64-unknown-linux-musl-gcc supports -Wswitch... yes
checking whether x86_64-unknown-linux-musl-gcc supports -Wwrite-strings... yes
checking whether x86_64-unknown-linux-musl-gcc supports -DNDEBUG... yes
checking whether x86_64-unknown-linux-musl-gcc supports -Wmissing-prototypes... yes
checking whether x86_64-unknown-linux-musl-gcc supports -Wno-traditional... yes
checking whether x86_64-unknown-linux-musl-gcc supports -Wstrict-prototypes... yes
checking whether x86_64-unknown-linux-musl-g++ supports -Werror... yes
checking whether x86_64-unknown-linux-musl-g++ supports -D_FORTIFY_SOURCE=2... yes
checking whether x86_64-unknown-linux-musl-g++ supports -Wall... yes
checking whether x86_64-unknown-linux-musl-g++ supports -Wcast-qual... yes
checking whether x86_64-unknown-linux-musl-g++ supports -Wextra... yes
checking whether x86_64-unknown-linux-musl-g++ supports -Wpointer-arith... yes
checking whether x86_64-unknown-linux-musl-g++ supports -Wredundant-decls... yes
checking whether x86_64-unknown-linux-musl-g++ supports -Wreturn-type... yes
checking whether x86_64-unknown-linux-musl-g++ supports -Wshadow... yes
checking whether x86_64-unknown-linux-musl-g++ supports -Wsign-compare... yes
checking whether x86_64-unknown-linux-musl-g++ supports -Wswitch... yes
checking whether x86_64-unknown-linux-musl-g++ supports -Wwrite-strings... yes
checking whether x86_64-unknown-linux-musl-g++ supports -DNDEBUG... yes
checking whether x86_64-unknown-linux-musl-g++ supports -Wabi... no
checking whether x86_64-unknown-linux-musl-g++ supports -Wctor-dtor-privacy... yes
checking whether x86_64-unknown-linux-musl-g++ supports -Wno-deprecated... yes
checking whether x86_64-unknown-linux-musl-g++ supports -Wno-non-template-friend... yes
checking whether x86_64-unknown-linux-musl-g++ supports -Wno-pmf-conversions... yes
checking whether x86_64-unknown-linux-musl-g++ supports -Wnon-virtual-dtor... yes
checking whether x86_64-unknown-linux-musl-g++ supports -Woverloaded-virtual... yes
checking whether x86_64-unknown-linux-musl-g++ supports -Wreorder... yes
checking whether x86_64-unknown-linux-musl-g++ supports -Wsign-promo... yes
checking whether x86_64-unknown-linux-musl-g++ supports -Wsynth... yes
checking whether ln -s works... yes
checking whether vsnprintf is in std... yes
checking whether getopt allows a + sign for POSIX behavior... configure: error: in '/build/source':
configure: error: cannot run test program while cross compiling
```
