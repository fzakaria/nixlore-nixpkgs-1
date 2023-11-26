From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildLuarocksPackage: save luarocks config as derivation
Date: Sun, 26 Nov 2023 14:29:35 +0000
Message-ID: <269402.c1826799268@nixpkgs.nixlore.dev>
In-Reply-To: <269402@nixpkgs.nixlore.dev>
References: <269402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269402#issuecomment-1826799268
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You could optimize by getting rid of the derivations and adding a function to lua which takes a luarock package and writes the config to a file, then the people who want to see the config file often can make a shell function which takes a luarock package and does nix build --expr

yeah it's possible. The PR could be reverted it's not critical but it does just like the kernel and other subsystems do. Before doing so it would be interesting to make sure this PR is the issue. I feel like  the eval issue existed before the PR (maybe it made it worse). Even I have noticed eval was slow on PRs but I thought that was due to the release extra-workload.

Historically I haven't paid much attention to eval, just recently I discovered rebuild-amount.sh thanks to your comment @Artturin https://github.com/Mic92/nixpkgs-review/issues/376 . 
I have several comments about the script:
- it should include timing info, ideally memory usage too
- so that we can track this in the PR bot.
I've started a discussion at
https://github.com/NixOS/nixpkgs/issues/269616

but I think we need - if it doesn't exist yet - an issue about the increase in eval time. What's the actual increase, how to improve it or how to limit the number of packages or even have different levels of dontRecurseIntoAttrs.
