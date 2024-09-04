From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: handle duplicate grammars
Date: Wed, 04 Sep 2024 00:22:35 +0000
Message-ID: <339076.c2327676324@nixpkgs.nixlore.dev>
In-Reply-To: <339076@nixpkgs.nixlore.dev>
References: <339076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339076#issuecomment-2327676324
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see one issue: Grammars are being filtered based on the meta information, but during the copy process, this meta information is dropped. This would create the same issue when different revisions of the same grammar exist.
> 
> As mentioned in [NotAShelf/nvf#368](https://github.com/NotAShelf/nvf/issues/368), the revision info can be appended to the grammar filename since treesitter only looks for filetype at the start of the filename, ignoring the rest.
> 
> I doubt anyone is including different versions of the same grammar, but for sake of correctness we should handle that edge case.

thats why I suggested `lib.getName`, outside of that the other option is `ln -sf`

packDir uses `lib.getName` to strip the stuff off the names to make the plugin filenames and it seems to strip them properly, and it solves the issue for me.

With meta as it is now though, yeah that does not work. But with my [suggested changes](https://github.com/NixOS/nixpkgs/pull/339076#discussion_r1741210898) it should, and does for me

I dont care which is chosen, `lib.getName` and `ln -sf` both work, but one of them should be chosen soon.
