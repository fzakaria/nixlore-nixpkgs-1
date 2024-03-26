From: "atagen" <atagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polonium: 0.6.0 -> 1.0b1
Date: Tue, 26 Mar 2024 00:03:31 +0000
Message-ID: <293465.c2019132046@nixpkgs.nixlore.dev>
In-Reply-To: <293465@nixpkgs.nixlore.dev>
References: <293465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293465#issuecomment-2019132046
X-GitHub-Login: atagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought that release notes stated it is the last version to support plasma5
> 
> > Update to Plasma 6. Plasma 5 is still available with this release, but the code quality is worse, it may have more (or fewer) bugs, and it is lacking shortcuts.

"Support" in this case appears to mean "registers itself as a kwin script at all", but practically tiling functionality is lost - unsurprising as the internals were reworked for Plasma 6 in this release. Loss of shortcuts is pretty big for a tiling plugin too.

> I do think that plasma5 package should also be present for backward compatibility

It appears v1.0 proper will deprecate Plasma 5 and push support for it off to a special branch, so preemptively splitting it into its own package seems worthwhile and congruent with the developer's intent: https://github.com/zeroxoneafour/polonium/issues/106

I would hope to see Plasma 5 support in general kept around for a while yet. Plasma 6 feels amazing but it seems even window management can cause fatal crashes at present - I get one with splitting out documents from OnlyOffice, and Polonium itself has some [window dragging related crashes](https://github.com/zeroxoneafour/polonium/issues/107). It's a pretty far cry from P5 in terms of everyday stability.
