From: "vgvassilev" <vgvassilev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xeus-cling broken
Date: Thu, 11 Jul 2024 06:26:35 +0000
Message-ID: <306782.c2222131787@nixpkgs.nixlore.dev>
In-Reply-To: <306782@nixpkgs.nixlore.dev>
References: <306782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306782#issuecomment-2222131787
X-GitHub-Login: vgvassilev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @vgvassilev, is there any chance you could tell us why this is happening?
> 
> The problem arose after we upgraded `cling` and `xeus-cling` from LLVM 9 to LLVM 13. My understanding is that this issue happens when some package has LLVM components compiled into it statically, and then also tries to dynamically link against libLLVM.so, resulting in an error about double-registering command line options.

It looks like we are hitting a similar issue to the issue in https://github.com/conda-forge/cppyy-cling-feedstock/pull/56. I've added a comment [here](https://github.com/conda-forge/cppyy-cling-feedstock/pull/56#issuecomment-1800307065) that explains why. In part the way llvm is built is "broken" as when it is built in mixed mode (dynamic libraries and static libraries) when we choose to link static libraries the llvm's cmake automatically appends libLLVM.so. 

> I saw that [xeus-cpp](https://github.com/compiler-research/xeus-cpp) runs against later LLVM versions, so presumably solved this problem somehow.

There is a hacky way to "fix" the broken package used in CppInterOp here: https://github.com/compiler-research/CppInterOp/pull/165

> (I was also wondering, should I be thinking about switching my efforts from the old cling + xeus-cling to CppInterop + xeus-cpp? The latter is better supported and is the approach of the future, right?)

The idea of this work is to supersede xeus-cling and we are getting there. It'd be good to start shipping them, too...
