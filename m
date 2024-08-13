From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] qt6.qtdeclarative: slightly less bad hack to make it build on Darwin again
Date: Tue, 13 Aug 2024 00:58:30 +0000
Message-ID: <334087.c2285149241@nixpkgs.nixlore.dev>
In-Reply-To: <334087@nixpkgs.nixlore.dev>
References: <334087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334087#issuecomment-2285149241
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > FWIW i was unable to reproduce on x64 darwin (big sur) building with and without the sandbox enabled.
> >
> >
> > Might be on the wrong branch? This is targeting staging-next. https://hydra.nixos.org/eval/1808219?filter=qt6.qtdeclarative&compare=1808209&full=
>
> i did check i was on staging-next and that the cmake changes were in the tree i was using. will double check once i have access to the machine later.
```
$ git status
On branch staging-next
Your branch is up to date with 'origin/staging-next'.
$ git log -n 1 
commit 45080a955932de96b78c631fe9b3518a4e7bf8a8 (HEAD -> staging-next, origin/staging-next)
Merge: 12873fb718e4 2d2404abaf13
Author: github-actions[bot] <41898282+github-actions[bot]@users.noreply.github.com>
Date:   Sat Aug 10 18:01:08 2024 +0000

    Merge master into staging-next
$ ls pkgs/by-name/cm/cmake/000-nixpkgs-cmake-prefix-path.diff
pkgs/by-name/cm/cmake/000-nixpkgs-cmake-prefix-path.diff
$ nix-build -A qt6.qtdeclarative
...
/nix/store/kasrw47ln7w6gs3a7v9plca4bvq0q2cd-qtdeclarative-6.7.2
$ uname -a
Darwin odel.lan 20.6.0 Darwin Kernel Version 20.6.0: Thu Jul  6 22:12:47 PDT 2023; root:xnu-7195.141.49.702.12~1/RELEASE_X86_64 x86_64 i386 Darwin
```
[edit] yeah, idk. i can just comment out the line with `python3` and the build works. python3 is not required. i do the same thing on linux and the build breaks. if someone is able to reproduce, printing out PATH and NIXPKGS_CMAKE_PREFIX_PATH in preConfigure would be somewhat helpful, also, `type -a python3`.
