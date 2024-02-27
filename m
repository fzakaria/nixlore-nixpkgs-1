From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thoughts on `isInOldestRelease`
Date: Tue, 27 Feb 2024 23:58:14 +0000
Message-ID: <291939.c1967934026@nixpkgs.nixlore.dev>
In-Reply-To: <291939@nixpkgs.nixlore.dev>
References: <291939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291939#issuecomment-1967934026
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're suggesting a slower deprecation cycle of up to 14 months.

> in order to actually avoid warnings for users, the third-party project has to synchronise releases to NixOS, which doesn't seem ideal.

They have implement the changes at _some_ point.
Without a way to notify them early of the otherwise silent but ready-to-go migration, further delays would have no use.
I doubt that many projects are willing to implement the necessary mechanisms to receive these warnings. The complexity of that, in terms of more complicating Nix wiring and other extra setup, may not be worthwhile.

> This `isInOldestRelease` function is super confusing

I'd be excited to have a better name for it. Probably part of the problem is talking about EOL while passing the release in which it's implemented instead. I've tried to make it do too much, trying to bake policy instead of just mechanism into the function.
How about `isKnownEndOfLife <latest release before change is merged>`? It's the same information, but perhaps with less confusion.
