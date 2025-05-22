From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovimUtils.wrapNeovimUnstable: support vim.o.exrc
Date: Thu, 22 May 2025 22:13:48 +0000
Message-ID: <395991.c2902700093@nixpkgs.nixlore.dev>
In-Reply-To: <395991@nixpkgs.nixlore.dev>
References: <395991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395991#issuecomment-2902700093
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > However, IMO this is a backwards incompatibility, albeit a subtle one. Therefore it should have a release note in [doc/release-notes/rl-2511.section.md](https://github.com/NixOS/nixpkgs/blob/b72ff2f539d8bded23cbf152ad15189a99306025/doc/release-notes/rl-2511.section.md?plain=1#L12).
> 
> To double check, because I have never heard of this
> 
> I just edit that file, correct?

Yes. Since you're the first entry, you'd replace the line saying:

> Create the first release note entry in this section!

An entry should be a markdown list item. See the 25.05 release notes (rl-2505.section.md) for examples.

You can build and browse the generated docs with `nix-shell ./doc --run devmode`.

> Also, it says
> 
> > To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead.
> 
> I am not 100% sure what this means.

Merge conflicts happen when multiple PRs touch the same line in the same file.

They're suggesting that (once the list has grown) you insert your entry in a random spot in the list. If everyone added to the start/end of the list, that'd lead to a lot of merge conflicts.

It doesn't make much sense currently, since there are no entries in the list yet. So if another PR adds an entry, we'll _have_ to deal with conflicts.
