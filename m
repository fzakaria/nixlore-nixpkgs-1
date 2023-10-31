From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell-language-server: allow specifying a set of formatters that should be included
Date: Tue, 31 Oct 2023 03:58:41 +0000
Message-ID: <261848.c1786402507@nixpkgs.nixlore.dev>
In-Reply-To: <261848@nixpkgs.nixlore.dev>
References: <261848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261848#issuecomment-1786402507
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My 2 cents here is that we should go with a default of

```nix
, supportedFormatters ? [ "fourmolu" "ormolu" "stylish-haskell" "floskell" ]
```

And have `[]` mean "disable all formatters".

If specifying the full list doesn't work for some reason, then I agree that `null` should mean "enable all formatters".

I agree that it is confusing to use `[]` to mean "enable all formatters".

> > We could also just set the list to all known formatters as default.
>
> okay, but I feel like that is even more confusing. The semantics is “remove everything that we know about that was not specified”, but if the top lists all formatters and a new one is added, that one is gonna be there as well, so “I don’t want any formatter” is not a guarantee we can give.

I agree with maralorn that setting to the list of all formatters is a good default and in general not confusing for end users.

> if the top lists all formatters and a new one is added

While I can imagine this happening (well, not currently, since Maralorn does a really good job maintaining HLS), this situation would just be considered a bug in the packaging here.  It would be straightforward for someone to find, fix, and send a PR.  I'd be pretty surprised if anyone was confused about this.
