From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_26: fix cross
Date: Wed, 26 Mar 2025 17:36:47 +0000
Message-ID: <392832.c2755221174@nixpkgs.nixlore.dev>
In-Reply-To: <392832@nixpkgs.nixlore.dev>
References: <392832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392832#issuecomment-2755221174
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the test failure came from `lib/tests/nix-for-tests.nix`?

> Can we please just have a simple derivation for 2.26 that works rather than trying to vendor a bunch of code from the Nix flake that keeps causing packaging issues…?

IMO that is not a totally fair way to look at this. We've been writing the code with the goal of including things in Nixpkgs the whole time --- it's not a "flake first" design at all. We're going from a single "big chungus" package to a package set. Sketchy free-floating overrides like the above are bound to cause problems.

The vast majority of the code changing here is from formatting, too.
