From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add support for more assemblers in pwntools
Date: Fri, 06 Sep 2024 07:20:11 +0000
Message-ID: <339556.c2333410763@nixpkgs.nixlore.dev>
In-Reply-To: <339556@nixpkgs.nixlore.dev>
References: <339556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339556#issuecomment-2333410763
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pkgsCross is not intended to be used in packages like this.

I’m sorry but this is a weird hill to die on. You claim there are “some packages which slipped through review” yet there’s copious amount of packages which use pkgsCross to, for example, include the AVR toolchain because they need it like QMK. But even assuming they’re wrong, you have wine which *also* uses pkgsCross to include mingwgcc. Are you saying wine shouldn’t be in x86_64-linux anymore but instead target mingw32? And if they’re somehow wrong too, what about apps that require the wasm toolchain for their build process? I see a couple that uses pkgsCross for that too. 

Are they all wrong? If so, what’s the solution, because pkgsBuildTarget definitely isn’t one, even disregarding the fact that the whole point of this PR is to not require people to include all the different toolchains and make them work out of the box if they want to do some CTFing or other forms of hacking.
