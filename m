From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clean up C compilers and stdenv
Date: Wed, 12 Mar 2025 07:30:15 +0000
Message-ID: <295038.c2716885867@nixpkgs.nixlore.dev>
In-Reply-To: <295038@nixpkgs.nixlore.dev>
References: <295038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295038#issuecomment-2716885867
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@trofi](https://github.com/trofi) I know you've long been worried about this, but check out https://github.com/philiptaron/nixpkgs/tree/gcc-ng-14. It looks just like LLVM packaging (minus being an older style, which will be fixed during code review), and very different from what Adam Joseph did. The LLVM packaging is not causing huge problems, and I don't expect this to either.
> 
> > For example I'm not convinced there is a way to cleanly build a compiler written in C++ that builds a C++ runtime library in a separate derivation.
> 
> The compiler itself is built with a C++ standard library built by the previous compiler. This is how it has to work, regardless of whether it is within one big derivation or across multiple.

Yeah, that makes a compiler plugin building a problem if you want to build it with a fresh compiler.

> > An example problematic dependency: g++ -> libstdc++ (produced by a compiler) -> g++ (via runtime dependency) -> libstdc++ (produced by a compiler). How do you build libstdc++ separately just once (or twice) to make sure there are no two libstdc++ present?
> 
> We `cd` into the dir for `libstdc++` and build just it. We're not stripping things out or hacking up the top-level configure script (only `libgcc` needs those hacks). There is no risk of accidentally building the runtime libs twice.
> 
> > Note that it's not a gcc-specific problem. clang has exactly the same problem.
> 
> No one told me about any clang problems. The Darwin and FreeBSD native bootstraps (both using Clang) are working fine.
> 
> > Their solutions are very awkward (manual patchelf wiping of dependencies)
> 
> There will be no patchelf hacks needed.

How many `libstdc++`s get pulled into the closure when you try to build a c++ project? The way you describe it you need two: one that is a dependency of `g++` and another that is built by it. Or you always use `libstdc++` built by a previous compiler.
