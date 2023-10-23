From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell-language-server: allow specifying a set of formatters that should be included
Date: Mon, 23 Oct 2023 08:50:23 +0000
Message-ID: <261848.c1774718486@nixpkgs.nixlore.dev>
In-Reply-To: <261848@nixpkgs.nixlore.dev>
References: <261848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261848#issuecomment-1774718486
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just the other day in the position, that I wanted to disable all formatters. (And exactly only the formatters.) Needing to copy the wrapper for that is not very reasonable. And it is the obvious semantic of the empty list. In my opinion the need of justification is on the inband coding of giving the empty list a different meaning.

I don’t see how 0 instead of 4 formatters is that much a different use case than 1 instead of 4 formatters. (Okay, there is obviously a 100% difference in the number of formatters.) Many projects don’t use a formatter or don’t want to or cannot use it via HLS.

And if you say "we can’t guarantee that we disable all formatters" then you also have to say that we can’t guarantee that we disable all but one formatter. But I don’t think this is a strong argument. Keeping the list of supported formatters up-to-date will be no problem.

I am also not a big fan of using "null" for this. We could also just set the list to all known formatters as default.
