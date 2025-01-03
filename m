From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clazy: fix darwin builds
Date: Fri, 03 Jan 2025 19:19:23 +0000
Message-ID: <366479.c2569703559@nixpkgs.nixlore.dev>
In-Reply-To: <366479@nixpkgs.nixlore.dev>
References: <366479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366479#issuecomment-2569703559
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Both platforms fail for me with:
>
> ```
> clazy-x86_64-darwin> Running phase: buildPhase
> clazy-x86_64-darwin> build flags: -j14 SHELL=/nix/store/45a4hms3bsmk23bzn0g0qfn663izq3f8-bash-5.2p37/bin/bash
> clazy-x86_64-darwin> [  0%] Building CXX object CMakeFiles/ClazyPlugin.dir/cmake_pch.hxx.pch
> clazy-x86_64-darwin> In file included from <built-in>:1:
> clazy-x86_64-darwin> In file included from /tmp/nix-build-clazy-1.12.drv-1/source/build/CMakeFiles/ClazyPlugin.dir/cmake_pch.hxx:5:
> clazy-x86_64-darwin> /tmp/nix-build-clazy-1.12.drv-1/source/src/checkbase.h:99:73: error: non-virtual member function marked 'override' hides virtual member function
> clazy-x86_64-darwin>    99 |                             clang::SrcMgr::CharacteristicKind FileType) override;
> clazy-x86_64-darwin>       |                                                                         ^
> clazy-x86_64-darwin> /nix/store/mhqm54z1jkwaxj1kcfvqlyaxkdljwiwl-clang-19.1.5-dev/include/clang/Lex/PPCallbacks.h:168:16: note: hidden overloaded virtual function 'clang::PPCallbacks::InclusionDirective' declared here: different number of parameters (11 vs 10)
> clazy-x86_64-darwin>   168 |   virtual void InclusionDirective(SourceLocation HashLoc,
> clazy-x86_64-darwin>       |                ^
> clazy-x86_64-darwin> 1 error generated.
> clazy-x86_64-darwin> make[2]: *** [CMakeFiles/ClazyPlugin.dir/build.make:77: CMakeFiles/ClazyPlugin.dir/cmake_pch.hxx.pch] Error 1
> clazy-x86_64-darwin> make[1]: *** [CMakeFiles/Makefile2:117: CMakeFiles/ClazyPlugin.dir/all] Error 2
> clazy-x86_64-darwin> make: *** [Makefile:166: all] Error 2
> ```
>
> You might want to rebase your branch onto the latest master because the Clang version was bumped in the latest staging-next iteration, and I think this error is related.

Didn't see those errors after rebasing against current master with recent clang

(`-- Found Clang (LLVM version: 19.1.5)`) - however, I noticed the checkphase was failing due to lack of awk/dirname/head, so I added toybox and gawk to the path, seems to build fine here on arm64 darwin.
