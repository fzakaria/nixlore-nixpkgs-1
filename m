From: "kxxt" <kxxt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracexec: Packaging improvements
Date: Thu, 09 May 2024 00:15:24 +0000
Message-ID: <310158.r2046944158@nixpkgs.nixlore.dev>
In-Reply-To: <310158@nixpkgs.nixlore.dev>
References: <310158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310158#pullrequestreview-2046944158
X-GitHub-Login: kxxt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your packaging effort! I have added some review comments and the test and licenses. Apart from that, there's some extra complexity for handling different architectures: `seccomp-bpf` feature isn't available for riscv64 architecture due to seccompiler doesn't support it: https://github.com/rust-vmm/seccompiler/pull/72 .

In general, you can take a look at my PKGBUILD at AUR: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=tracexec

And a kind reminder that in the future tests should be run single threaded, with `RUST_TEST_THREADS=1`
