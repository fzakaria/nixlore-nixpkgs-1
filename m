From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell-language-server: allow specifying a set of formatters that should be included
Date: Mon, 23 Oct 2023 14:56:01 +0000
Message-ID: <261848.c1775394099@nixpkgs.nixlore.dev>
In-Reply-To: <261848@nixpkgs.nixlore.dev>
References: <261848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261848#issuecomment-1775394099
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could also just set the list to all known formatters as default.

okay, but I feel like that is even more confusing. The semantics is “remove everything that we know about that was not specified”, but if the top lists all formatters and a new one is added, that one is gonna be there as well, so “I don’t want any formatter” is not a guarantee we can give.

In Haskell I’d solve that semantic issue with an enum, since this is a Haskell thing maybe you’d be open to the two possibilities:

`{ allFormatters = {} }`
`{ theseFormatters = [ "ormolu", "stylish-haskell" ] }`

These kinds of discussions is why I try to avoid designing any kind of public API. There’s never a good general solution that isn’t either too complicated, or plain wrong, or even worse, misleading.
