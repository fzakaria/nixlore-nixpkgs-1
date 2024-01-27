From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cling, xeus-cling: vendor llvm
Date: Sat, 27 Jan 2024 03:28:02 +0000
Message-ID: <283989.c1912945192@nixpkgs.nixlore.dev>
In-Reply-To: <283989@nixpkgs.nixlore.dev>
References: <283989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283989#issuecomment-1912945192
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A few thoughts here, it's been a few years so I don't remember everything perfectly:
> 
>     * Cling is pretty tightly bound to a given LLVM release, in this case LLVM 9. I don't think you're going to have luck trying to build Cling with a totally different LLVM version.

it builds -- do you have any suggestions on a good way to test? note that the current darwin build is generating errors when run (missing incudes) and this PR seems to get further but generates different errors (finds includes but has unresolved symbols). linux can include iostream and write to cout. that's the extent i've tested.

>     * Building with Root's LLVM fork could potentially work, but why? You'll just have replaced the current Nixpkgs build of LLVM 9 with another (slightly weird/patched) version.

there is a maintenance burden. LLVM9 is different enough from newer LLVMs that the toolchain requires a bunch of special cases for everything to work. there are some darwin bugs with the current toolchains i'm working on and not having to support older toolchains will make the changes and the code simpler. there is a cost to just leaving things as is. 

> 
>     * Over its history, Cling has sometimes required patches to both LLVM and Clang. IIRC, an earlier version of this derivation used a vendored LLVM. But this was not preferred, because then Hydra had to build another whole other copy of LLVM. It's more efficient to use Nixpkgs' own LLVM build when possible.

given cling is the only package using LLVM9 it already is requiring Hydra to build a whole other LLVM.

> In short, I don't think it'll be easy to get rid of LLVM 9. It might be worth getting in touch with the Cling team to see if a new release might be coming soon.

a new version was released in December.
