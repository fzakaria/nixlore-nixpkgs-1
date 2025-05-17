From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Sat, 17 May 2025 17:43:28 +0000
Message-ID: <400351.c2888509812@nixpkgs.nixlore.dev>
In-Reply-To: <400351@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#issuecomment-2888509812
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I like the principal this introduces but will complicate LLVM greatly when we have the toolchain attributes. Instead of just doing `pkgsLLVM`, we would have `useClang.useLLD.useLLVMbintools.useLLVMunwinder.useCompilerRT.useLibcxx.pkgs.hello` just to do `pkgsLLVM.hello`.

I thought a bit more about the entrypoint for this in #402298.

And no, my proposal would not be limited to *only* those `useXX` style things. My idea would be to provide them on-top to some "collections" of options. The `useXX` style arguments would only be useful for stuff like `pkgsBolt`, IIRC. Those where you want a better CLI interface for some experiments. For LLVM, you'd still put together all the options you need for a sensible configuration and have a shortcut like `llvm.pkgs.hello`. Or `static.pkgs.hello` etc.

> We also have to maintain compatibility with previous versions of nixpkgs (see https://hintjens.gitbooks.io/social-architecture/content/chapter4.html)

Well, that's kind of exactly my point. There is a certain degree of compatibility that we should keep.. and I fear this will be higher when introducing variants. Personally, I wouldn't mind, **if** we come up with a better interface that solves all those problems, to actually deprecate and eventually remove the `pkgsXXX` "variants" entirely.

> and would likely still have the problem of eval with aliases if we shoved it into aliases.

I don't understand this part.
