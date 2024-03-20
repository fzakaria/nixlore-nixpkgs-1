From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Wed, 20 Mar 2024 17:20:08 +0000
Message-ID: <293838.c2010139884@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2010139884
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Not banishing otherwise valid values with questionable reasons like "it does not look good enough on this particular search engine"

i never said this.  i just wanted it to be easily viewable in a browser.  popular web browsers do not support "gemini" links at the time of writing

> Making that meta attribute future-proof

going back later and saying "actually this can be ipfs" is a trivial change only affecting documentaion.

the bug i'm worried about is code assuming it will always be http while the documentation does not specify that.

> Based on questionable heuristics like inspecting opaque fields

`src.meta.homepage` is not opaque.

any derivation can have a `meta.homepage` attribute.  `src` is a derivation.

it is, however, somewhat unintuitive.  do you want me to document it better?

> Questionable heuristics that introduced bugs in otherwise functioning code already in the Nixpkgs codebase, yay!

that is a misrepresentation of what happened.  the only thing that happened is i evaluated code that does not evaluate.

you should not pass `stdenv.mkDerivation` a `src` attribute that does not evaluate.

additionally, the actual package was not broken, the only thing that was broken was a transient value only reachable by ofborg-eval recursing for derivations.
