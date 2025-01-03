From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: Fix exit status on bootloader install error
Date: Fri, 03 Jan 2025 20:55:44 +0000
Message-ID: <369867.c2569805418@nixpkgs.nixlore.dev>
In-Reply-To: <369867@nixpkgs.nixlore.dev>
References: <369867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369867#issuecomment-2569805418
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we change `die()` to always exit with a non-zero status code if `errno` is `0`? We don't ever use `die` in the happy path.

That could be done, that would still be bad.

`die()` should be removed outright. Anywhere it is used, we are losing information. The return/exit value it provides is likely unrelated to the exact failure mode, especially since Rust is not designed to work like Perl does.

Right now, using `die()`, you get a mystery value that may or may not be the same depending on factors that should be unrelated. For example, right here, how the equivalent to `mkdir -p` (`create_dir_all`) or `touch` (`OpenOptions::create`) may change `errno` because the dir/file creation fails since the files exist, even though it is not a relevant failure.

In fact, using `errno` in Rust seems misguided all the time *except* when building your own abstractions calling directly into `libc` functions. I don't even get why `errno` is exposed in that way in Rust.

* * *

So, *I* will not be refactoring `switch-to-configuration-ng`. I don't have the time, nor do I have the energy. I fixed the issue following the current intent of the code: being a mostly 1:1 port of the perl script. Those two `exit(1)` are how it is in the perl script.

I would suggest not blocking the PR and moving the goalpost into making it a refactor of the whole way error handling is done. Especially since this is more correct than it is currently, especially under the original design decision.
