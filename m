From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Wed, 20 Mar 2024 01:30:49 +0000
Message-ID: <294347.c2008528008@nixpkgs.nixlore.dev>
In-Reply-To: <294347@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#issuecomment-2008528008
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It is clear you gave no reason why this field should point to an HTTP-browsable site to begin with.
> 
> it is supposed to be presented to the user via sites like search.nixos.org

First, this is a backwards thinking: Nixpkgs can exist without the search engine, the search engine can't exist without Nixpkgs.

Second, what is the problem in providing a pointer to a repository that is not HTTP-reachable?  Why the search engine can't return non-HTTP links as pieces of info?

There is a truckload of non-HTTP-links info already, such as licenses, descriptions, platforms...

Or should we provide an [OSI link](https://opensource.org/licenses) for each license and another for each [broken platform](http://www.tribblix.org/)?

> 
> therefore it should be a link that can be opened by a browser

1. Again, eycandy.
2. Non Sequitur. A pointer to a repository is still a point to a repository regardless the browser's capabilities of reaching and ~~eyecanding~~  rendering it.

> 
> > This is irrelevant.
> 
> the existance of a similar but semantically different field is extremely relevant.

Can you follow the context of what I wrote? "This is irrelevant" is explained right below: being useful to automation scripts is not a demerit for a pointer to a repository.

> there is no reason for this field to represent a machine-readable git repository, as there is already another field that represents that.

No, there is not. 

Relying on `src.some-obfuscated-ill-documented-field-never-intended-to-be-exported` is a really bad idea. 
One year ago a change in the algorithms that generated `git archive` tarballs caused a massive haul over the Internet: https://lwn.net/Articles/921787/

Curiously Nixpkgs was not affected because our fetchers do not deal with the archives but rather with their contents.

Hell, we have in-house examples!
The whole `pkgs/data/fonts` needed to be rewrote because some leaked implementation details of `fetchzip` changed!

> yes, that is exactly the relevance

The relevance of `meta.repository` is helping update scripts?

> yes, while mirror repositories are common, i don't think modeling that is worth the added complexity.

You can easily replicate the `meta.license` approach.

And, complexity? You are complaining about complexity, when you are writing such a complicated code that it broke an otherwise completely unrelated code?

> 
>     1. most fetchers already handle mirrors in some way

Why are you bringing the fetchers? 
Can you fix in a single subject?

Just because your `meta` code broke some `fetch`er, it does not follow we should talk about both.

> 
>     2. having the user pick from a list of mirrors may cause confusion, needlessly clutter the UI, and make using the value more difficult

1. A user (that is indeed a programmer) that should be used to multi-valued fields?
2. We already have lists of maintainers, licenses and platforms, and no one complained about confusion, needless clutter, and difficulties of using the value.
3. The search.nixos.org webmaster is free to pick only the `head` of `meta.repository` if the "cluttering" is such a serious concern.

> if you can show me a practical usecase where multiple values would be helpful, i can update this to allow multiple values.

Oh boi....

**You yourself employed an unofficial mirror to GForth!**

https://github.com/forthy42/gforth

> Gforth **mirror** on GitHub **(original is on Savannah)**

Or what? Savannah is not eyecandy enough when compared to GitHub's bells and whistles for mentally-overloaded programmers?

https://git.savannah.gnu.org/cgit/gforth.git/
