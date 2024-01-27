From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cling, xeus-cling: vendor llvm
Date: Sat, 27 Jan 2024 02:57:20 +0000
Message-ID: <283989.c1912931483@nixpkgs.nixlore.dev>
In-Reply-To: <283989@nixpkgs.nixlore.dev>
References: <283989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283989#issuecomment-1912931483
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few thoughts here, it's been a few years so I don't remember everything perfectly:

* Cling is pretty tightly bound to a given LLVM release, in this case LLVM 9. I don't think you're going to have luck trying to build Cling with a totally different LLVM version.
* Building with Root's LLVM fork could potentially work, but why? You'll just have replaced the current Nixpkgs build of LLVM 9 with another (slightly weird/patched) version.
* Over its history, Cling has sometimes required patches to both LLVM and Clang. IIRC, an earlier version of this derivation used a vendored LLVM. But this was not preferred, because then Hydra had to build another whole other copy of LLVM. It's more efficient to use Nixpkgs' own LLVM build when possible.

In short, I don't think it'll be easy to get rid of LLVM 9. It might be worth getting in touch with the Cling team to see if a new release might be coming soon.
