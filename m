From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xeus-cling broken
Date: Fri, 12 Jul 2024 00:37:09 +0000
Message-ID: <306782.c2224215463@nixpkgs.nixlore.dev>
In-Reply-To: <306782@nixpkgs.nixlore.dev>
References: <306782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306782#issuecomment-2224215463
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it to work by passing `enableSharedLibraries = false` when building Cling. No change was need to `xeus-cling`. Commit here: https://github.com/codedownio/nixpkgs/commit/9fcd1d95e3df6b2cd75bcba0923c8dd4266a28ce.

However, this requires a whole rebuild of LLVM, which we probably don't want to do in Nixpkgs. So now I'm looking for another way to accomplish the same thing.

I tried making a copy of `llvmPackages_13.llvm.lib` and manually deleting the relevant `.so` files, but that didn't work -- the build found them anyway.

Perhaps I can tweak Cling's CMake configs as done in https://github.com/compiler-research/CppInterOp/pull/165, although I'm scared to add so much CMake code. 

I was also looking at https://github.com/root-project/cling/commit/d73fdd2198e40f7978899277eee599392d393ea6, and wondering if that commit might improve matters. Any chance a new release of Cling might be coming soon that would include this?
