From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-modules: remove version checks for unsupported GHC
Date: Wed, 31 Jan 2024 20:06:48 +0000
Message-ID: <284477.c1919861650@nixpkgs.nixlore.dev>
In-Reply-To: <284477@nixpkgs.nixlore.dev>
References: <284477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284477#issuecomment-1919861650
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if we can maybe in a first step do the PR without causing whitespace changes so that we can make sure that the semantic stays stable and then do a second commit/PR which cleans up the whitespace? But maybe that’s overcautious.

I like the idea. I split the whitespace change into a second commit.

Then I did:
- `nixpkgs-review rev HEAD~1 -b haskell_updates` to test only the first commit: "703 packages updated"
- `nixpkgs-review rev HEAD -b haskell_updates` to test the whitespace change: "703 packages updated"

Some of those packages are python3.11 packages, which makes me wonder.. did this make any sense at all? How do I test whether my change actually causes rebuilds or not?
