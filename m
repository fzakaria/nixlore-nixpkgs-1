From: "I-Al-Istannen" <I-Al-Istannen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: JReleaser
Date: Sat, 20 Apr 2024 09:52:33 +0000
Message-ID: <303400.c2067622441@nixpkgs.nixlore.dev>
In-Reply-To: <303400@nixpkgs.nixlore.dev>
References: <303400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303400#issuecomment-2067622441
X-GitHub-Login: I-Al-Istannen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried this here https://github.com/NixOS/nixpkgs/pull/301914 a while ago simplify the spoon nix flake :^)

Packaging the jar file works and the PR should be fine, but I had some blockers building from source. Getting jreleaser to build *deterministically* is a challenge I wasn't able to overcome so far without sacrificing revision information. JReleaser decided to bake in the date and revision of the last git commit into its binary. Therefore, to properly package jreleaser we need to check out the *git* repository. Sadly, the `fetchgit` or `fetchFromGitHub` helpers are *not deterministic* if you keep `.git`: The object layout is subject to change.

The only real solution I see is cloning without .git and making *my own git commit*. Sadly, users will then see *a revision that does not exist* in their `--version` output, which I consider to be *bad*.

This issue is therefore blocked on upstream I'd say (or nixpkgs maintainers are fine with merging my PR packaging the jar file). If upstream doesn't care about random hashes ending up in their revision that would also be a possible solution.
