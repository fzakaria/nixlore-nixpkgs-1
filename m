From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mold 2.39 segfault on darwin
Date: Sat, 17 May 2025 12:59:53 +0000
Message-ID: <407674.c2888374427@nixpkgs.nixlore.dev>
In-Reply-To: <407674@nixpkgs.nixlore.dev>
References: <407674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407674#issuecomment-2888374427
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even more interestingly, this was [suggested](https://github.com/NixOS/nixpkgs/pull/402472/files#r2064724282) a couple of weeks ago. But apparently, that was not what made it work on brew. [The formula for mold](https://github.com/Homebrew/homebrew-core/blob/3f598f2790cce64c1d6690538d7438e6e123d96b/Formula/m/mold.rb#L59-L65) does have some different build arguments, but the version of `tbb` they use is in fact [`2022.1`](https://github.com/Homebrew/homebrew-core/blob/3f598f2790cce64c1d6690538d7438e6e123d96b/Formula/t/tbb.rb) so it might not be entirely `tbb` at fault here. I just broke my darwin VM, so could you try with:
```nix
  cmakeFlags = [
    "-DMOLD_LTO:BOOL=ON"
    "-DMOLD_USE_MIMALLOC:BOOL=ON"
    "-DMOLD_USE_SYSTEM_MIMALLOC:BOOL=ON"
    "-DMOLD_USE_SYSTEM_TBB:BOOL=ON"
  ];
```
