From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix build error with llvm
Date: Mon, 23 Sep 2024 19:05:03 +0000
Message-ID: <330048.c2369133164@nixpkgs.nixlore.dev>
In-Reply-To: <330048@nixpkgs.nixlore.dev>
References: <330048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330048#issuecomment-2369133164
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Applying patches that have no effort to upstream behind them means that we will be stuck with them forever, making it more and more difficult to update packages as they accumulate.

I understand that, I just didn't know if it would or wouldn't be accepted.


> This is exactly the same situation as the Meson Zig stuff, and similar to the default LLVM flags one, and it's frustrating and stressful to have to explain it again. Getting LLVM, Zig etc working is great — I'm really happy to see more diversity of that sort of thing in Nixpkgs — but please stop adding patches or flags overrides to packages in cases where you're not totally confident there's not a better, more maintainable way to fix the problem.

I can understand that it is frustrating but this is why we have PR's and why we have people reviewing. Not everyone knows everything or is familiar with each ecosystem in nixpkg so people who are familiar with that stuff should be reviewing PR's.



> I'm just going by what I saw in the thread being fetched:
> 
> > I think this patch does not fix non-x86 builds.
> > It feels to me that NixOS should provide a linker wrapper that does
> > not force --dynamic-linker=.

We might be able to add a flag to CC wrapper to disable loading in the dynamic linker but I'm concerned that would break any build tools which the Makefiles generate. Also, aarch64 doesn't require this patch so anything non x86 should work fine (aarch64 has a different problem that is unrelated).
