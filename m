From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: parse markdown files with multiple headings
Date: Tue, 05 Dec 2023 22:32:20 +0000
Message-ID: <272329.c1841734122@nixpkgs.nixlore.dev>
In-Reply-To: <272329@nixpkgs.nixlore.dev>
References: <272329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272329#issuecomment-1841734122
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is in some way a problem inherited from the the docbook document model and having to somehow represent it in markdown. in nrd we chose to use the entire non-include portion of a part fragment after the first heading as the `partintro` element, and to forbid section inside this just for simplicity. there's no reason we couldn't render subheadings of parts as subsections of the partintro, but as you've noted the TOC generation would have to be modified slightly.

we're not entirely sure you're using parts the way nrd intends; they're supposed to be top-level splittings of the document into a collection of related topics. they're not supposed to be nested. perhaps your trouble would already be solved by making each "topic" a chapter, rather than a nested part?
