From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Thu, 31 Oct 2024 13:33:38 +0000
Message-ID: <352277.c2449856217@nixpkgs.nixlore.dev>
In-Reply-To: <352277@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#issuecomment-2449856217
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

haven't looked at it in details but before you spend more time on this, I just wanted to say I am skeptical about this (it pains me to be negative about someone motivated to contribute with the plugin infra resilience, which I am really excited about !). Loading the module doesn't mean the plugin works, especially if it's lazy loaded. sqlite.nvim passes the nvimRequireCheck yet it fails miserably to load sqlite.so.
`nvimRequireCheck` was added as a quick & simple way bandaid until we get something better. This adds complexity without necessarily bringing much confidence whether the plugin is going to work (would be interesting to see what the `204 packages failed to build:` uncovers).

I think the effort would be best spent differently. 
For instance the neovim wrapper automatically brings plugin dependencies but it's not true in the nvimRequireCheck (not for transitive dependencies at least). Fixing this would let us run more of the tests (neorg for instance ?).
I dont know where you set your boundaries about neovim @khaneliman but if you are interested about the broader testing picture, there is some evangelism to be done IMO:
the use of `setup` in neovim plugins also makes their usage harder (https://mrcjkb.dev/posts/2023-08-22-setup.html). The use of plenary.nvim and PlenaryBusted to run tests is a pain (hiphish has some interesting posts about it).
