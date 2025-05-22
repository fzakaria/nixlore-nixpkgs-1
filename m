From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovimUtils.wrapNeovimUnstable: support vim.o.exrc
Date: Thu, 22 May 2025 22:05:34 +0000
Message-ID: <395991.c2902681890@nixpkgs.nixlore.dev>
In-Reply-To: <395991@nixpkgs.nixlore.dev>
References: <395991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395991#issuecomment-2902681890
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, IMO this is a backwards incompatibility, albeit a subtle one. Therefore it should have a release note in [doc/release-notes/rl-2511.section.md](https://github.com/NixOS/nixpkgs/blob/b72ff2f539d8bded23cbf152ad15189a99306025/doc/release-notes/rl-2511.section.md?plain=1#L12).

To double check, because I have never heard of this

I just edit that file, correct?

Also, it says

> To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead.

I am not 100% sure what this means.

> (less "pure"; more things are sourced from default config locations; maybe list examples, or better yet, a canonical list of things that are now sourced that weren't before?)

it is not appreciably less pure than it was before. Nothing extra is sourced outside of the sysinit.vim and the exrc files, and it only sources exrc when you turn exrc on. The previous one was impure, because it still sources `plugin/*.{lua, vim}` files in your config directory, but that has not been changed.

> how users can restore the old behaviour (using -u themselves in wrapperArgs)

is there a way to get the path to the generated init.lua? That would be needed for this. Its been a long time since I have properly looked at this wrapper in that level of depth because I don't use it, so I am unsure.
