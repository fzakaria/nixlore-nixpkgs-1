From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PR #321550 causes bugs with nix and markdown grammars
Date: Wed, 14 Aug 2024 03:13:35 +0000
Message-ID: <332580.c2287754165@nixpkgs.nixlore.dev>
In-Reply-To: <332580@nixpkgs.nixlore.dev>
References: <332580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332580#issuecomment-2287754165
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so yeah, in conclusion, they could already find the queries before this pr went through and now some things are having trouble finding them because of this change. I say revert it probably but that is probably up to you teto or mango or hummem or whoever.

In the meantime, if you avoid lazy loading nvim-treesitter and load at startup it seems to be more reliable? (EVEN THOUGH THAT SHOULDNT MATTER AND WHY IT DOES IS BLOWING MY MIND because like, grammars dont need nvim-treesitter to work and also they are still resolved via packDir function to be added with start plugins regardless of where you add nvim-treesitter.withAllGrammars)

So highly confusing why it is an issue, I have no clue, but it does seem to be the problem.
