From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: 0.192 -> 0.193
Date: Mon, 23 Jun 2025 21:06:35 +0000
Message-ID: <402441.c2997942043@nixpkgs.nixlore.dev>
In-Reply-To: <402441@nixpkgs.nixlore.dev>
References: <402441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402441#issuecomment-2997942043
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`clang` search order (added `-v`):
```
x86_64-unknown-linux-gnu-clang++ -std=c++11 -D_GNU_SOURCE -DHAVE_CONFIG_H -DLOCALEDIR='"/home/slyfox/dev/git/nixpkgs-master/outputs/out/share/locale"'  -DDEBUGPRED=0 -DSRCDIR=\"/home/slyfox/nm/elfutils-0.193/src\" -DOBJDIR=\"/home/slyfox/nm/elfutils-0.193/src\"   -iquote . -I. -I../lib -I.. -I./../libelf -I./../libebl -I./../libdw -I./../libdwelf -I./../libdwfl -I./../libdwfl_stacktrace -I./../libasm -I../debuginfod  -std=c++11 -Wall -Wshadow    -Wnull-dereference -Wimplicit-fallthrough -Werror -Wunused -Wextra    -D_FORTIFY_SOURCE=3 -Wno-unused-private-field -MT srcfiles.o -MD -MP -MF .deps/srcfiles.Tpo -c -o srcfiles.o srcfiles.cxx -v

clang -cc1 version 19.1.7 based upon LLVM 19.1.7 default target x86_64-unknown-linux-gnu
#include "..." search starts here:
 .
#include <...> search starts here:
 .
 ../lib
 ..
 ./../libelf
 ./../libebl
 ./../libdw
 ./../libdwelf
 ./../libdwfl
 ./../libdwfl_stacktrace
 ./../libasm
 ../debuginfod
 /nix/store/7mk6c0p1jvxm3vq2my5swi5jlidby1h7-libcxx-x86_64-unknown-linux-gnu-19.1.7-dev/include
 /nix/store/dq74bpzl9dkh0j0745y3p9y5brlqsy44-compiler-rt-libc-x86_64-unknown-linux-gnu-19.1.7-dev/include
 /nix/store/6jk61by0f6dzxfg0mkwhb0v7dg35sk5i-libunwind-x86_64-unknown-linux-gnu-19.1.7-dev/include
 /nix/store/dnkga7gjlhwhbqy7wb4mvx35384fpmq1-zlib-x86_64-unknown-linux-gnu-1.3.1-dev/include
 /nix/store/zzvkl51807jvrg8j3zgl1r45nzrq6csk-zstd-x86_64-unknown-linux-gnu-1.5.7-dev/include
 /nix/store/5mnyq5n7s8bzas9amcqza8id5m76ba3i-bzip2-x86_64-unknown-linux-gnu-1.0.8-dev/include
 /nix/store/zzqb3pxnidny4nr4kzhxwplaw4k18k1q-xz-x86_64-unknown-linux-gnu-5.8.1-dev/include
 /nix/store/ffw6bc7wb2w283fsfzd492f8r0lw875q-sqlite-x86_64-unknown-linux-gnu-3.50.1-dev/include
 /nix/store/d7l5b4ibq94h1vrkkx045nvldgh8jgj7-curl-x86_64-unknown-linux-gnu-8.14.1-dev/include
 /nix/store/8hfdbdfbfavsh2kf64gdhfgayd4zla6d-brotli-x86_64-unknown-linux-gnu-1.1.0-dev/include
 /nix/store/2zn34fdsfxmpfhdzfcr114xs21g8vh3j-krb5-x86_64-unknown-linux-gnu-1.21.3-dev/include
 /nix/store/aqsm2vpc2lfab9ppfzncwl2h9q0ya72x-nghttp2-x86_64-unknown-linux-gnu-1.65.0-dev/include
 /nix/store/6awbp8yp4dm1fgcgdgfrb7y7clknl9r3-libidn2-x86_64-unknown-linux-gnu-2.3.8-dev/include
 /nix/store/pl51fnydqp93lxhqxmkh6s78mazm397k-openssl-x86_64-unknown-linux-gnu-3.4.1-dev/include
 /nix/store/4q33kriab2hdcflnf1ny6pvj2xg4jk57-libpsl-x86_64-unknown-linux-gnu-0.21.5-dev/include
 /nix/store/kyhbn03ccwpw0xpszv95r2mvxmkamyjd-libssh2-x86_64-unknown-linux-gnu-1.11.1-dev/include
 /nix/store/qmkqd1lyp2vp0lwgl9b2934hf9sr6ww8-json-c-x86_64-unknown-linux-gnu-0.18-dev/include
 /nix/store/ci0f7qj9q36nc3wija3pibsn3vp083lb-libmicrohttpd-x86_64-unknown-linux-gnu-1.0.1-dev/include
 /nix/store/avk3z4jfa221bq4lfhbnx9ci4xw3l50d-libarchive-x86_64-unknown-linux-gnu-3.8.0-dev/include
 /nix/store/b6p6g38y8gab6mwbm651qa01mi44pv42-attr-x86_64-unknown-linux-gnu-2.5.2-dev/include
 /nix/store/20c2nqd3ckww4a6n5xlvqrxv0x3343bh-acl-x86_64-unknown-linux-gnu-2.3.2-dev/include
 /nix/store/7mk6c0p1jvxm3vq2my5swi5jlidby1h7-libcxx-x86_64-unknown-linux-gnu-19.1.7-dev/include/c++/v1
 /nix/store/0nw2p0v6z56jmwd6kil258n8ggc44fab-x86_64-unknown-linux-gnu-clang-wrapper-19.1.7/resource-root/include
 /nix/store/j5fw8dw29qnkpq0fp1cw00jcnm4r9rb6-glibc-x86_64-unknown-linux-gnu-2.40-66-dev/include
End of search list.
```
`gcc` search order:
```
$ g++ -std=c++11 -D_GNU_SOURCE -DHAVE_CONFIG_H -DLOCALEDIR='"/home/slyfox/dev/git/nixpkgs-master/outputs/out/share/locale"'  -DDEBUGPRED=0 -DSRCDIR=\"/home/slyfox/nm/elfutils-0.193/src\" -DOBJDIR=\"/home/slyfox/nm/elfutils-0.193/src\"   -iquote . -I. -I../lib -I.. -I./../libelf -I./../libebl -I./../libdw -I./../libdwelf -I./../libdwfl -I./../libdwfl_stacktrace -I./../libasm -I../debuginfod  -std=c++11 -Wall -Wshadow    -Wnull-dereference -Wimplicit-fallthrough -Werror -Wunused -Wextra    -D_FORTIFY_SOURCE=3 -Wno-unused-private-field -MT srcfiles.o -MD -MP -MF .deps/srcfiles.Tpo -c -o srcfiles.o srcfiles.cxx -v

#include "..." search starts here:
#include <...> search starts here:
 .
 ../lib
 ..
 ./../libelf
 ./../libebl
 ./../libdw
 ./../libdwelf
 ./../libdwfl
 ./../libdwfl_stacktrace
 ./../libasm
 ../debuginfod
 /nix/store/4wsmvv5saznifza1b8kx5rpjc7dvzvs9-flex-2.6.4/include
 /nix/store/zs5crhr67zp8cxn7dh4mwq08zw3sb31m-gettext-0.22.5/include
 /nix/store/b6k07i5hpjilwfkmmpvi5p1zsf7zrdfl-bzip2-1.0.8-dev/include
 /nix/store/99mambdfxnpm6rkdjbf1hhgdg87caxa3-zlib-1.3.1-dev/include
 /nix/store/j7srhraly1gf2zklj4wbdby02a1z7ckx-zstd-1.5.7-dev/include
 /nix/store/sw32cxs33z40axz67x7iqllwjvvxcznx-xz-5.8.1-dev/include
 /nix/store/q70y1hc004sa6h8hd4jvg3l8ybwa11r1-sqlite-3.50.1-dev/include
 /nix/store/wznrhnlrvamvihizpnizjfh5hs55z98n-curl-8.14.1-dev/include
 /nix/store/v35431pqdgjr19lr8qi977kg0v41viyn-brotli-1.1.0-dev/include
 /nix/store/48wm9h7wf8ds4wkwgzzcqfrp7l722dm8-krb5-1.21.3-dev/include
 /nix/store/9pn6y4zlszr9w26rg2h52l3sd0wvzjvd-nghttp2-1.65.0-dev/include
 /nix/store/9j67k582x3vgcijfiyralx5bj1b33gdg-libidn2-2.3.8-dev/include
 /nix/store/k0699a27nkj4c2xn67bjcpfa08nqn9l4-openssl-3.4.1-dev/include
 /nix/store/y37r7yjyvnzzd648lpdgflynfj55hpns-libpsl-0.21.5-dev/include
 /nix/store/9wbcb5zbzgmih0y41qzhg6fz5zdsi085-libssh2-1.11.1-dev/include
 /nix/store/ihafi3khxki1xihbbdjs3prl7dvfj35x-json-c-0.18-dev/include
 /nix/store/9msrqbaickdqdqr9d0916rarrm0z4s97-libmicrohttpd-1.0.1-dev/include
 /nix/store/8vk1592f5qpyf3n02yiykh000mshn74j-libarchive-3.8.0-dev/include
 /nix/store/30j3mdzy1ghvki2a52lmsdvqx2b0zdav-attr-2.5.2-dev/include
 /nix/store/v2drnxjaw1vzzzciqf6m49r5zrv1md2a-acl-2.3.2-dev/include
 /nix/store/sa7j7cddyblhcb3ch3ds10w7nw75yjj1-gcc-14.3.0/include/c++/14.3.0/
 /nix/store/sa7j7cddyblhcb3ch3ds10w7nw75yjj1-gcc-14.3.0/include/c++/14.3.0//x86_64-unknown-linux-gnu
 /nix/store/sa7j7cddyblhcb3ch3ds10w7nw75yjj1-gcc-14.3.0/include/c++/14.3.0//backward
 /nix/store/sa7j7cddyblhcb3ch3ds10w7nw75yjj1-gcc-14.3.0/lib/gcc/x86_64-unknown-linux-gnu/14.3.0/include
 /nix/store/sa7j7cddyblhcb3ch3ds10w7nw75yjj1-gcc-14.3.0/include
 /nix/store/sa7j7cddyblhcb3ch3ds10w7nw75yjj1-gcc-14.3.0/lib/gcc/x86_64-unknown-linux-gnu/14.3.0/include-fixed
 /nix/store/x4cz3spvw0bwwz5sjsdn2qm4f89rcryn-glibc-2.40-66-dev/include
End of search list.
```
Looks the same. Both start from `.`, both have `./stack` as a binary in local directory.

Ahh! It's because `gcc` happens not to `#include <stack>` in `iostream`. To trigger the same bug on `gcc` it's enough to add an unused `#include <stack>` into `src/srcfiles.cxx`.
