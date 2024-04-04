From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Thu, 04 Apr 2024 00:19:19 +0000
Message-ID: <293838.c2035843126@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2035843126
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rhendric a lot of meta attributes are already computed from other attributes, for the record.

Yes, but:
* That isn't an argument that it's a good idea and should be continued.
* From my reading of `check-meta.nix`, I see:
  1. `name`—only references scalar attributes
  1. `outputsToInstall`—references a list attribute that only contains strings
  1. `position`—kind of magic
  1. `unfree`, `broken`, `unsupported`, `insecure`—does a lot of stuff but mostly appears to only reference other things from `meta`?
  1. `available`—*optionally* traverses dependencies, can be disabled

  `repository` would be the first to pull directly from a complex attribute not already part of `meta`, which is a threshold worth pausing at, because of precisely the sort of problem we've just witnessed.

> 1. no longer testable via CI

More like no longer needs to be tested via CI, because for most packages there'll be nothing to test.

> 2. will need to be re-implemented by everyone that wants this data

As soon as ‘everyone’ is more than one nice-to-have link in the search app, I'll entertain this objection.

> 3. makes it much more work if anyone wants to change the logic in the future

Fully disagree; I think changing logic in `check-meta.nix` is much more fraught than changing logic in the search app, because the former is at the root of everything for everyone.

> 4. one of the main ways to access this data is via repl, so "just implement it at the other end" means telling every user to handle it themselves

Telling every user who looks this information up *in the REPL* (and how many of those are there going to be) to check two attributes instead of one is not much of a cost.

> 5. putting the logic outside nixpkgs doesn't fix the eval errors, it just ignores them (and most consumers, like nixos-search, will have no way of handling them, since there is no way to catch an abort)

As already noted, addressing eval errors outside of Nix is easier than inside, and consumers can always filter the packages down to a set they're interested in. You're proposing changing what `src` attributes are required to evaluate under what conditions just so that you can put logic intended to populate a search result field in Nixpkgs instead of in the search app—this is clearly a case of the tail wagging the dog.
