From: "impl" <impl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jam: set std=c89
Date: Wed, 27 Dec 2023 21:11:14 +0000
Message-ID: <277024.c1870629398@nixpkgs.nixlore.dev>
In-Reply-To: <277024@nixpkgs.nixlore.dev>
References: <277024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277024#issuecomment-1870629398
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Without this change, on recent Clang, compilation (at least on `aarch64-darwin`) is blocked on two classes of error spread across three sites:
> 
> ```
> jam.c:169:1: error: type specifier missing, defaults to 'int'; ISO C99 and later do not support implicit int [-Wimplicit-int]
> make1.c:392:8: error: call to undeclared function 'unlink'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
> parse.c:102:20: error: call to undeclared function 'yylineno'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
> ```
> 
> `-std=c89` can be substituted with `-Wimplicit-int -Wimplicit-function-declaration` but - based on my not at all scientific survey of similar-ish nixpkgs changes in the wake of the LLVM upgrade - it seems that this comes back to C99-as-default. My concern would be that the next LLVM upgrade might require adding more to `-Wimplicit-int -Wimplicit-function-declaration` whereas `-std=c89` is hopefully the last change needed here.

Got it! I'm on Linux with possibly an older version of Clang so I don't think I've seen that behavior yet. Makes sense - thanks for clarifying.

BTW, if you're feeling particularly bad about using `NIX_CFLAGS_COMPILE`, you should be able to do something like `make CFLAGS=-std=c89` and `./jam0 -sCCFLAGS=-std=c89`, but I don't think it's a huge deal. (And yes, it's really `CCFLAGS`. Similarly Jam uses `C++FLAGS` for C++.)
