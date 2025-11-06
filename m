From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Thu, 06 Nov 2025 00:37:49 +0000
Message-ID: <387072.c3494272237@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-3494272237
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Generally I don't really care too much about (non-functional) style, but there are several committers who do. I really think the culture of Nixpkg's reviews should change to heavily encourage committers to use the access they have with "Allow edits and access to secrets by maintainers" to reduce review cycles of things that are either:
> 
>     1. Non-controversial Nixpkgs norms (finalAttrs, mainProgram, other things that are easy to forget or newish)
> 
>     2. Non-functional (ordering of attributes, periods, caps)
> 
> 
> And either explain what you did ("great work, I just cleaned-up things so it's easy to override") or link to a document that does (I don't think this exists).
> 
> This is what I do at work and it works well I think.

I have a solution that I could propose to fixing this:

New PR's use a pre-commit hook (not required, but helpful for maintainers not accidentally commiting without formating) along with ci formatting and when approved all formatting has to meet before merging. 

Later on we can do treewide fixes to formating, which working on nixfmt-rfc-style is best for this and adding configuration for nixpkgs so these formatting rules apply to nixpkgs and not a random nix project.

There is two downsides to this:
1. Pre-Commit hooks are pain to most maintainers that are having massive pr's that change the files treewide.
2. Requires work on nixfmt-rfc-style
