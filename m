From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages should be more easily overridable
Date: Sat, 25 Jan 2025 11:18:51 +0000
Message-ID: <375431.c2613932728@nixpkgs.nixlore.dev>
In-Reply-To: <375431@nixpkgs.nixlore.dev>
References: <375431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375431#issuecomment-2613932728
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to me there is a bit of a rats nest of problems here. Incidentally I bumped into a problem caused by this, and excacerbated by the fact that `.override` does not compose. I think `(foo.override { lost = 1; }).override { wins = 1; }` has last-override-wins semantics, which further complicates writing composable overlays.

I wonder if this really needs thinking about in broader terms, for example:
* https://github.com/NixOS/nixpkgs/issues/273815
* https://github.com/NixOS/nixpkgs/issues/295039
* https://github.com/NixOS/nixpkgs/issues/116691

I have a specific use case for this right now which is dropping patches from `llvmPackages_git` which have landed upstream. If you do something like drop a patch from compiler-rt, and drop a patch from clang, it is difficult to get a `pkgsLLVM` which is correct, without bumping into issues like infinite recursion.

For this usecase I was wondering about introducing an `llvmPackages` argument which enables patch filtering as a band aid. Perhaps it would be useful to collect other specific use cases here.
