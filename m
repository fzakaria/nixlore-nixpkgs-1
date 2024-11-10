From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: remove -arch from cc/ld wrapper
Date: Sun, 10 Nov 2024 07:12:25 +0000
Message-ID: <354511.c2466617790@nixpkgs.nixlore.dev>
In-Reply-To: <354511@nixpkgs.nixlore.dev>
References: <354511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354511#issuecomment-2466617790
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thefloweringash do you remember why you added these originally?

It was long enough ago that some details have been lost. There's a little background in https://github.com/NixOS/nixpkgs/pull/114817/. At the time I was focused on bringing up `aarch64-darwin` by cross compiling stdenv from `x86_64-darwin`. For the CC wrapper I don't see why this couldn't have been covered by `-target`, but perhaps that was somehow inconvenient? For the bintools wrapper, it seems important that invocations of `ld` use the correct architecture. When invoked through clang the [Darwin toolchain driver will pass `-arch`](https://github.com/llvm/llvm-project/blob/e4c14190bb097162e15cd5822b3de97ea7bac0d6/clang/lib/Driver/ToolChains/Darwin.cpp#L176-L178), but I would want to be sure that a direct invocation in a cross compiling environment used the correct arch value.

There's precedent in the nixpkgs clang wrapper for making some flags conditional on the absence of the `--target` argument, see https://github.com/NixOS/nixpkgs/pull/291901. If the flag is still required for cross completion, perhaps it could be similarly conditional?
