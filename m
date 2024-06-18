From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs eval time is increasing too fast
Date: Tue, 18 Jun 2024 06:20:18 +0000
Message-ID: <320528.c2175152121@nixpkgs.nixlore.dev>
In-Reply-To: <320528@nixpkgs.nixlore.dev>
References: <320528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320528#issuecomment-2175152121
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did the number of derivations that we build also grow linear over this time frame?

Packages increase ~8k per release.

> We also not just added new packages but also increased derivation count on existing ones i.e. importing Cargo.lock in buildRustPackage.

Also packages 'by-name' is dynamic.

~~I wonder the possibility of having~~ an [eval multi-core](https://determinate.systems/posts/parallel-nix-eval/).

Or some other hack, 'by-name' could be generated and static, also optimized/cached. Would that help? Needs to be confirmed.

Lockfiles and it's bundled dependencies in nixpkgs being bad, yes.

It's hard to point to a single problem here.

This is only getting worse unless we do something. Question is what?
