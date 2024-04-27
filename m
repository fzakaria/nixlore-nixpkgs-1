From: "liam-murphy14" <liam-murphy14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.undetected-chromedriver: init at 3.5.4
Date: Sat, 27 Apr 2024 17:01:30 +0000
Message-ID: <277808.c2081096024@nixpkgs.nixlore.dev>
In-Reply-To: <277808@nixpkgs.nixlore.dev>
References: <277808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277808#issuecomment-2081096024
X-GitHub-Login: liam-murphy14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @ToasterUwU, thanks for your interest, I would be happy to re-open this PR.

I initially closed it because I wanted to build the `chromedriver` dependency in a NixOS-friendly way by adding it as a dependency for this derivation, but that made me realize there are a couple issues. 

1. The existing `chromedriver` derivation does not support `aarch64-linux`, which I would like to support with this library, so I first opened [this related PR](https://github.com/NixOS/nixpkgs/pull/291414) for a different `chromedriver` build which supports `aarch64-linux`.
2. The `undetected-chromedriver` library has to modify the `chromedriver` binary on its first run, which is antithetical to the immutable Nix derivation, so I rewrote the `undetected-chromedriver` derivation to do the patching at build time. It's pretty hackish, and depends on my PR from the first point getting merged. I have it on [a branch](https://github.com/liam-murphy14/nixpkgs/tree/add-python-undetected-chromedriver) in my nixpkgs fork if you want to take a look.

All in all, I think the most practical thing to do for now is reopen this PR, and just download a mutable `chromedriver` binary which can be patched on first run. Only thing is pre-built binaries can have some trouble on NixOS, so YMMV. I have just been using my fork of nixpkgs to build my projects which use `undetected-chromedriver` for now, using my unmerged PR from point 1 and my rewritten derivation.
