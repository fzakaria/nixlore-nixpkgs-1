From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: refactor `harePackages` into `hareThirdParty`
Date: Fri, 01 Dec 2023 10:28:38 +0000
Message-ID: <269946.c1835847026@nixpkgs.nixlore.dev>
In-Reply-To: <269946@nixpkgs.nixlore.dev>
References: <269946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269946#issuecomment-1835847026
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, the other language packages such as `python` and `nodejs` are naming this way and has no issues with `nodePackages` naming.

I think it's because they are interpreted languages. A better comparison to `Hare` would be `Nim`, which had a `nimPackages` and latter [removed it](https://github.com/NixOS/nixpkgs/pull/268685#issue-2001867929).

>
> Also, it should be name `hareLibraries`, `hareExetended` or something else because in there website they call it this way[1], `hareThirdParty` is can be also confuse with [hare-third-party-support](https://harelang.org/platforms#third-party-support) and [third-party-tool](https://harelang.org/tools/)
>
> [1] - https://harelang.org/extended/

I've used `hareThirdParty` because `Hare` uses the directory `<prefix>/src/hare/third-party` for libraries which are not part of it's standard library: see [`hare-json`](https://git.sr.ht/~sircmpwn/hare-json/tree/e24e5dceb8628ff569338e6c4fdba35a5017c5e2/item/Makefile#L11), a third party extended support library, and [`hare-toml`](https://codeberg.org/lunacb/hare-toml/src/commit/6f367d45ee743581d14cae53587ba571882808f9/Makefile#L12), a third party library, which is not part of the extended support.

But I can see your point that `hareThirdParty` can still cause confusion. Perhaps in a PR adding a new library, the set may be renamed to `hareThirdPartyLibs`.
