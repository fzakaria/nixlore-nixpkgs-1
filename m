From: "kxxt" <kxxt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracexec: Packaging improvements
Date: Sat, 18 May 2024 14:41:46 +0000
Message-ID: <310158.c2118845043@nixpkgs.nixlore.dev>
In-Reply-To: <310158@nixpkgs.nixlore.dev>
References: <310158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310158#issuecomment-2118845043
X-GitHub-Login: kxxt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hmm, this seems to introduce a build failure in the check phase on aarch64-linux:
> 
> ```
> error: linker `aarch64-linux-gnu-gcc` not found
> ```
> 
> @WilliButz No clue about that one. Should Rust aarch64 have a working GCC out of the box?

I defined it here: https://github.com/kxxt/tracexec/blob/main/.cargo/config.toml . It's because rust defaults to linking with `cc` and that will fail with a recent gcc(e.g. gcc13/14) when cross-compiling from x86_64 host to aarch64 target.
