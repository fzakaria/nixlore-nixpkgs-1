From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Sat, 17 May 2025 14:54:54 +0000
Message-ID: <400351.c2888440031@nixpkgs.nixlore.dev>
In-Reply-To: <400351@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#issuecomment-2888440031
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So there is two sides to this PR:
1. We will be able to prevent those variants from being used inside nixpkgs via CI. That's really good, because it helps us moving *away* from them.
2. Encoding the variants as a concept like this makes them more "stable" or "official" (as a concept!), imho, than the current package sets. I dislike that.

Those package sets have more problems, even when they are split to variants. And I would really like to explore a future where we might get rid of them entirely.

I think the middle-ground of only exposing those things called "variants" here, when *aliases are enabled* would be good thing to do. It would enforce them not being used via CI (right?). And it also makes sense semantically, because they *are* just aliases for a certain way to call `nixpkgs` (the function). Also it doesn't introduce first-class concepts - in fact to the contrary, because aliases already have the connotation of something that is on the way out, something that is a compatibility layer only etc.
