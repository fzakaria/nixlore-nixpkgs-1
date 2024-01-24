From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenvAdapters.useLibsFrom: consider reverting or changing the interface
Date: Wed, 24 Jan 2024 20:03:21 +0000
Message-ID: <283517.c1908830618@nixpkgs.nixlore.dev>
In-Reply-To: <283517@nixpkgs.nixlore.dev>
References: <283517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283517#issuecomment-1908830618
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Silly question: why not use the default compiler and libstdc++ / libc++ that comes with it?

The intent is to use the old compiler, but omit the old libstdc++ from the closure and from the runpaths. Keeping only the newest libstdc++ at runtime is important for shared libraries, e.g. for native python extensions.

There are two use-cases: 1) intermittent breakages like e.g. tensorflow and openvino right now (I didn't scan for more, but historically there have been many) which are usually fixed with a bunch of includes, but it's a burden for the maintainer to find those and prepare the patches; 2) variants of packages that consistently require the older toolchain, e.g. using cuda's compiler driver.

> Using a single default library is much simpler

👍🏻 This is exactly the intended usage. The issue is that if we keep an "adapter", it should do something sensible outside those intended use-cases...

> libc++ vs libstdc++ play: do you want to allow libc++ override against libstdc++ toolchain or the vice versa?

My understanding is that `libcxx` is more or less a replacement for `libstdc++`, so only one should be used at a time? I don't know how handle libc++ generally, but I want the general solution restricted to `.*linux` and libstdc++ lead to always using the newest libstdc++ at runtime.

> or turning into an unconditional error

I think it's still in early stages and shouldn't have metastasized 😆
