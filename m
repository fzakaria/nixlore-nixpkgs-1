From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: cross-compilation within minimal-bootstrap
Date: Sat, 12 Dec 2026 13:52:15 +0000
Message-ID: <569681.c7652760736@nixpkgs.nixlore.dev>
In-Reply-To: <569681@nixpkgs.nixlore.dev>
References: <569681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569681#issuecomment-7652760736
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux and riscv64-linux now bootstrap natively from hex0, without bootstrap-files.  On aarch64-linux the stdenv, hello, jq, ninja and python3Minimal build; on riscv64-linux (RISE boards) the stdenv and hello build.

Branch: <https://github.com/yzhou216/nixpkgs/tree/minimal-bootstrap-aarch64-riscv64>.  The x86_64-linux and i686-linux derivations are unchanged from master.

The aarch64 part builds on your work: the Mes aarch64 port and bugfixes, the tinycc-bootstrappable and TinyCC branches, and the move to GCC 4.7.  Those commits carry a `Co-authored-by` trailer for you.  The riscv64 part follows your linux-headers and dynamic linker changes.  The Mes, TinyCC and mescc-tools fixes found along the way went upstream (bug-mes, tinycc-devel, oriansj/mescc-tools#60).

This adds aarch64 and riscv64 to stage0 as native builds, which conflicts with #494106 cross-compiling them from x86_64.  I plan to open it against staging as two stacked PRs, aarch64 first, then riscv64.  Would you rather have it rebased onto #494106 or folded into #487398 instead?
