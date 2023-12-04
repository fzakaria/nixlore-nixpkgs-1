From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.fileset` should have a way to filter directories
Date: Mon, 04 Dec 2023 12:17:48 +0000
Message-ID: <271307.c1838518805@nixpkgs.nixlore.dev>
In-Reply-To: <271307@nixpkgs.nixlore.dev>
References: <271307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271307#issuecomment-1838518805
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like to bunch up many operations into a single call, because composition tends to be more flexible and self-explanatory. Nonetheless, maybe we have a case here where combined functionality is not to the detriment of flexibility, and does not result in ambiguity? (Note: check again)
What about

```nix
fileset.filterNodes {
  directory = { name, hasExt, ... }: ... /*bool*/;
  file = { name, hasExt, ... }: ... /*bool*/;
}
```

Still not getting good vibes tbh.

> 2\. an inverted predicate

`filter`'s assignment of meaning to `true` and `false` has always struck me as arbitrary, and the only way I can remember it is the design rule of having the least negations. Matching `false` to inclusion into the result would be "wrong" according to such a rule, even if it is "positively" excluded. Inclusion is what matters. Did I confuse you yet? Anyway...

Perhaps by joining these filter functions, the still somewhat arbitrary meaning appears more consistent, and is easier to get right?
