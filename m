From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.libc: fix infinite recursion
Date: Sat, 19 Apr 2025 15:05:54 +0000
Message-ID: <375330.c2816743123@nixpkgs.nixlore.dev>
In-Reply-To: <375330@nixpkgs.nixlore.dev>
References: <375330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375330#issuecomment-2816743123
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why does it not imply everything `pkgsLLVM` does already?
> 
> This is something @alyssais and I agreed upon. We shouldn't be conflating a libc and a toolchain.

I can see how you don't want to conflate those in settings like `useLLVM` etc. - fully agree.

But at the "top-level package set" level? It really makes no sense to expose something that is not useful to many. Those package sets don't enable any functionality, they are just a shorthand for those who don't (want to) know about the details.

> Yes and no. It's very useful for trying to see how an LLVM libc stdenv works.

You could still achieve the same with a manual override for `crossSystem` right? Which seems good enough if you're not using this regularly.

Edit: Additionally, there comes a certain degree of "support" with defining a top-level package set. The support level is **tiny**, of course, but making this a top-level package set at least indicates, that someone cared about making this thing work in principle at some point in time. Which seems not to be the case for an "experiment" like this, where the actual goal (IIUC) is to make `pkgsLLVM.pkgsLLVMLibc` work.
