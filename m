From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Tue, 05 Aug 2025 20:39:52 +0000
Message-ID: <383165.c3156567179@nixpkgs.nixlore.dev>
In-Reply-To: <383165@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#issuecomment-3156567179
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am with @sternenseemann here. We shouldn't regress on conceptual clarity for expediency, it will bite us later.

The right thing to do is stop using Hadrian. The approach in GCC NG and LLVM is the right one. Then we can correctly not conflate build and host while *also* no having massive closure sizes.

And in the no custom setup case, we should not be building setup from scratch every time at all. Surely that will yield most of the perf gains right there.
