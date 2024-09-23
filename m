From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix build error with llvm
Date: Mon, 23 Sep 2024 19:42:21 +0000
Message-ID: <330048.c2369214469@nixpkgs.nixlore.dev>
In-Reply-To: <330048@nixpkgs.nixlore.dev>
References: <330048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330048#issuecomment-2369214469
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We might be able to add a flag to CC wrapper to disable loading in the dynamic linker but I'm concerned that would break any build tools which the Makefiles generate. Also, aarch64 doesn't require this patch so anything non x86 should work fine (aarch64 has a different problem that is unrelated).

Yeah, that's a good point.  In this case at least, that wouldn't be a problem, because we're always cross compiling for LLVM, and could do it per platform.  But it would break future LLVM-native builds, unless we achieve always cross compiling before then.

Another option might be to find a Linux make flag we could set that would only add --no-dynamic-linker in the right cases, but even if such a thing exists, it doesn't help any other package.

Maybe our linker wrapper needs to be smarted about when it sets --dynamic-linker? Hopefully there's _something_ in the flags that would indicate this isn't the sort of thing that should have a dynamic linker set?
