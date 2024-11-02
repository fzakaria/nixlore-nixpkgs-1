From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] postgresql: improve passthru.tests
Date: Sat, 02 Nov 2024 14:46:43 +0000
Message-ID: <352966.c2453012817@nixpkgs.nixlore.dev>
In-Reply-To: <352966@nixpkgs.nixlore.dev>
References: <352966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352966#issuecomment-2453012817
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it just occurred to me: are `passthru.tests` things even run by Hydra? IIRC this isn't the case and thus we need some kind of alternative exposure.

Given that we want a `nixos/tests/postgresql` subtree anyways, how about we add a `default.nix` in there that adds attributes for each test-case and for each version?

Then we can do `nix-build nixos/tests/postgresql` to run all tests.
And ecah `pkgs.postgresql` needs to pick the correct attributes from `pkgs.nixosTests` in `passthru.tests` (same for all extensions having test-cases).

I think Nextcloud does it that way already if you'd like to see it in the wild.

Does that sound reasonable? Are you interested in doing that? Otherwise, I'd be willing to take over soonish (at least not today).
