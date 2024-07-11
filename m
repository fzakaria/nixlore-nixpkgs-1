From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xeus-cling broken
Date: Thu, 11 Jul 2024 11:07:35 +0000
Message-ID: <306782.c2222647957@nixpkgs.nixlore.dev>
In-Reply-To: <306782@nixpkgs.nixlore.dev>
References: <306782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306782#issuecomment-2222647957
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It'd be good to start shipping them, too...

Okay, I'll take a look at packaging those.

> It looks like we are hitting a similar issue to the issue in https://github.com/conda-forge/cppyy-cling-feedstock/pull/56.

Thanks for the pointers! I've looked this over but I could definitely use some advice on how to proceed before I start trying to adapt one of these solutions.

Here's what I've gathered: `cling`/`libcling.so` are built with some parts of LLVM statically linked in (see [here](https://github.com/conda-forge/clangdev-feedstock/pull/134#discussion_r614334133)). But when we build `xeus-cling`, we end up dynamically linking to a `libLLVM-13.so`, which causes the problem.

Conceptually I'm not even sure how to resolve this, because `xeus-cling` actually #includes LLVM stuff in a few places, so it may need to link against LLVM itself. I tried sticking `-DLLVM_LINK_LLVM_DYLIB=OFF` in the cmake flags for `xeus-cling`, but no luck.

Do I need to build Cling itself differently? Or is there some way to fix this by only touching `xeus-cling`?
