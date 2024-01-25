From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenvAdapters.useLibsFrom: consider reverting or changing the interface
Date: Thu, 25 Jan 2024 12:24:43 +0000
Message-ID: <283517.c1910099543@nixpkgs.nixlore.dev>
In-Reply-To: <283517@nixpkgs.nixlore.dev>
References: <283517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283517#issuecomment-1910099543
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative question to ask is: is it reasonable for anyone to rely on `gcc11Stdenv` coming with gcc11's libstdc++? I'd say right now it seems like an internal, because `gccXXStdenv`s behave differently from `clangStdenv`:

```
❯ nix build github:NixOS/nixpkgs/master#clangStdenv.cc
❯ cat result/nix-support/cc-ldflags 
-L/nix/store/j00nb8s5mwaxgi77h21i1ycb91yxxqck-gcc-13.2.0/lib/gcc/x86_64-unknown-linux-gnu/13.2.0 -L/nix/store/np3cndfk53miqg2cilv7vfdxckga665h-gcc-13.2.0-lib/lib ...
❯ nix build github:NixOS/nixpkgs/master#gcc11Stdenv.cc
❯ cat result/nix-support/cc-ldflags 
 -L/nix/store/qzd8pw1rmpbnzl3ivf549i41pilx3xyj-gcc-11.4.0-lib/lib
```

So maybe instead of attempting the generalization of `useLibsFrom` we should consider changing the meaning of `gccXXStdenv`s?
