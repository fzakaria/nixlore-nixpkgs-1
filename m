From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: discourage overrideAttrs within Nixpkgs
Date: Tue, 01 Jul 2025 15:27:37 +0000
Message-ID: <421201.c3024519732@nixpkgs.nixlore.dev>
In-Reply-To: <421201@nixpkgs.nixlore.dev>
References: <421201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421201#issuecomment-3024519732
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also think it's a problem when you outlaw/discourage something that's so heavily used across nixpkgs, including by what I'd call "exemplar" packages. What are we then saying to people who are trying to learn from other, well regarded, packages? "We wouldn't accept this today"? Well then we wouldn't be accepting some of our core packages like LLVM either. Does the alternative we're proposing to people _actually_ lead to a better situation, if it's even a sufficient replacement? If not, we're just leaving people in limbo.

When we were putting together this idea on Matrix, we discovered that there are actually very few unique occurrences of overrideAttrs in Nixpkgs when you take into account that something like 80% are overrides of generated packages that could be replaced in bulk with a better abstraction.  Several of us had the intention of gradually working through all those and implementing better alternatives.  But I opened the documentation PR first, explaining the rationale, because the alternative was explaining it separately on every one of those PRs.  Nobody intends to have packages using overrideAttrs around in Nixpkgs contrary to the guidelines forever.
