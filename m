From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbsd.{sys,stand}: Pin clang18 & make useful running out of a nix store
Date: Sun, 06 Sep 2026 12:29:36 +0000
Message-ID: <371695.c5559220153@nixpkgs.nixlore.dev>
In-Reply-To: <371695@nixpkgs.nixlore.dev>
References: <371695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371695#issuecomment-5559220153
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, that makes sense, thank you! i took a look, and it looks like `openbsd.sys` is in fact already broken on master (af8ad534c6dc23cac562c372e66d81f2bb487b9a), since patches fail to apply after #534600. on 9bf58daaeb8d33817deddd290a74f1688611379e (the merge commit of master and #552510), the build of `openbsd.sys` succeeds. and what i'm finding there is good: `pkgsCross.x86_64-linux.openbsd.openbsd.sys` builds even if we change the `llvmPackages_18` pin to `llvmPackages_19` or `llvmPackages_20`! later versions fail to build (including the current default of 21), but that's still a notable bump that would help us towards removing llvm 18.

i don't know how else to test other than building, but given that the original issue was about it failing to compile, maybe this is good enough to bump the pin? if there are VM tests or something we can run we'll do that too, though we'll have to see about their current state given its already broken :p
