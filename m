From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildMozillaMach: expunge old assumptions
Date: Sun, 28 Apr 2024 17:11:46 +0000
Message-ID: <307478.r2027187624@nixpkgs.nixlore.dev>
In-Reply-To: <307478@nixpkgs.nixlore.dev>
References: <307478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307478#pullrequestreview-2027187624
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 307478` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- firefox-unwrapped
- firefox-unwrapped.debug (firefox-unwrapped.debug.debug ,firefox-unwrapped.debug.symbols)
- firefox-unwrapped.symbols (firefox-unwrapped.symbols.debug ,firefox-unwrapped.symbols.symbols)

I only built `firefox`, since a full nixpkgs-review would probably take a _while_, but I can set one off overnight if necessary/if you're not already running one (it would probably be less than ideal to break thunderbird by accident, for example).

Looking back on my notes of stuff I had to change to use this on a checked-out source tree, I think this addresses pretty much everything. I apparently had to set `SHELL=/bin/sh` (I normally use Fish) for `buildPhase`, but that seems like probably an upstream problem and/or something subtle about my any-nix-shell setup. Apart from that I think it's just "having the dependencies available to run linting/tests", which is out of scope for this derivation.

Reviewed-by: keysmashes <keysmashes@users.noreply.github.com>
