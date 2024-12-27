From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 27 Dec 2024 14:50:54 +0000
Message-ID: <365057.c2563771758@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#issuecomment-2563771758
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * `toolchain` overlaps with everything else, but can't be reduced to a shorthand for other flags. It implies `linker`, `cc`, `bintools`, but other code still will have to check `toolchain`. This is problematic and will invite expressions to check the incorrect value because in normally cases they are associated with each other.

Right. What I’d like is that `toolchain` is *only* shorthand for other flags, and that all downstream packages check `linker`, `cc`, `bintools`, `unwind`, etc. It’s okay if we don’t make everything downstream perfectly orthogonal for now as long as we make an effort to check what the packages actually care about.

Though, really, once we do that, it seems that the utility of the `toolchain` shorthand is small enough – constructing custom cross package sets is not *that* common a use‐case – that we can simply dispense with it entirely.

> * `bintools` overlaps with `linker`. I appreciated this is future work, but then I'd at least enforce that the behavior matches the prescription, i.e. if we have conflicting `bintools` and `linker`, I'd fail for now.

Actually, I believe the correct thing for Darwin today is LLVM `bintools` but Apple `linker`. AIUI we use very little of `cctools` at this point and it’s basically an LLVM platform as far as bintools go.
