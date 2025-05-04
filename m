From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: stop passing --with-ld when cross compiling
Date: Sun, 04 May 2025 18:57:23 +0000
Message-ID: <400734.c2849366972@nixpkgs.nixlore.dev>
In-Reply-To: <400734@nixpkgs.nixlore.dev>
References: <400734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400734#issuecomment-2849366972
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the ping. first of all, 100% agree that `--with-ld` needs to go. we want to use the bintools supplied to the cc-wrapper, not the one supplied to the gcc build. I would've done that in #395000 had I noticed.

now, it seems that I was foreshadowing when I said

> Because the original option could still be useful in other situations I'm not keeping into account (such as gcc) I suggest keeping both

because gcc does indeed have a very special quirk: `-B` entries are ignored if they contain a suffix AND the tool is being executed by collect2 instead of directly by the gcc process. this means the example given by @pcc (`gcc -B/tmp/foo- foo.c`) ignores the option -- but `gcc -B/tmp/ foo.c` does honor it, and so does `gcc -B/tmp/foo- -print-prog-name=ld`. it's hard to justify this behavior, I personally think it's a bug. clang certainly does not do that. none of it is documented.

More in depth explanation
In particular what happens is that `collect2` ignores `GCC_EXEC_PREFIX` or `-B` options in `COLLECT_GCC_OPTIONS` when searching for tools (ld, nm, strip). It uses only `COMPILER_PATH` and `PATH` for that. I guess their rationale is that collect2, despite being a gcc internal, is supposed to have the same interface as ld...

Now, gcc [does add `-B` options and `GCC_EXEC_PREFIX` to `COMPILER_PATH` when invoking `collect2`](https://github.com/gcc-mirror/gcc/blob/1c5cf7cc82d3a2afa5d4fb90049456be408c2a7a/gcc/gcc.cc#L9277)... except that it [only adds entries that exist as directories](https://github.com/gcc-mirror/gcc/blob/1c5cf7cc82d3a2afa5d4fb90049456be408c2a7a/gcc/gcc.cc#L2972). This is because `COMPILER_PATH` isn't supposed to have paths with suffixes, I guess.

rather than changing the whole approach to use `$PATH` instead of `-B`, we can restore the suffix-less `-B` option and that should work around the bug. that way, non-buggy compilers like clang can still benefit of the advantages of `-B` (like being able to specify suffixes, releasing a hidden `cc.targetPrefix == bintool.targetPrefix` requirement, and being more hermetic as it is not inherited)
