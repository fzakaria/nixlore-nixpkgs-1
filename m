From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovimUtils: make installing queries in treesitter grammars optional
Date: Mon, 30 Sep 2024 17:17:07 +0000
Message-ID: <344849.c2383754385@nixpkgs.nixlore.dev>
In-Reply-To: <344849@nixpkgs.nixlore.dev>
References: <344849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344849#issuecomment-2383754385
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we could easily programmatically add installQueries = true for the niche grammars?

We could probably just take the difference between the lists.

But if thats hard, we could also just add the override for those 11 grammars individually.

Ill give it a shot here I guess.

But yeah having installQueries = false by default is simply returning to the status quo from before the ["also move queries PR"](https://github.com/NixOS/nixpkgs/pull/321550#issuecomment-2269967316)

It was changed such that it includes queries for all languages.

That caused issues because most of them actually want the queries from nvim-treesitter, not the ones from the grammars themselves.

Then there was the collate grammars PR, which unintentionally reverted the "also move queries PR" in addition to also grouping them, which ALSO caused issues. That PR was also subsequently reverted due to throwing build failures with duplicate grammars when using withAllGrammars

So now we have this PR, which has them disabled by default, but now allows us to include them if we want them. Thus, hopefully, solving the issue.

All we would need to do to fix these niche grammars is install them with installQueries = true.

Having them have this setting set by default via some sort of override would be nice, but even without that, it is still an improvement.
