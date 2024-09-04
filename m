From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: handle duplicate grammars
Date: Wed, 04 Sep 2024 17:09:13 +0000
Message-ID: <339076.c2329585080@nixpkgs.nixlore.dev>
In-Reply-To: <339076@nixpkgs.nixlore.dev>
References: <339076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339076#issuecomment-2329585080
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `ln -sf` or `lib.getName` is not really acceptable to me. Sure, this will produce the same result, as before #319233, BUT this is undefined behavior. I have no idea what treesitter used to choose on duplicate grammars, but I would prefer explicit exclusion of grammars.

Ideally, the implementation just raises a human-friendly error on duplicate grammars (but different revs) and adds an option to exclude grammars.

But unfortunately, I don't really have time for this right now, feel free to propose your ideas, because I don't have any idea how to implement such exclusion mechanism. As this issue is blocking for many people, I opened a new PR (#339589) with a workaround for now (`ln -sf`).

P.S. `lib.getName` shouldn't be used, as this filtering is pretty costly ([`O(n^2)`](https://github.com/NixOS/nixpkgs/blob/master/lib/lists.nix#L1767C48-L1767C54); filtering here was heavily inspired by `lib.lists.unique`)
