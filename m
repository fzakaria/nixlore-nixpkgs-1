From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Wed, 20 Mar 2024 19:27:12 +0000
Message-ID: <293838.c2010454725@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2010454725
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can we at least say "https links are preferred when available"? but it has to be a browsable tree, no linking to tarballs, that can go in `downloadPage` if necessary.

Yes.

> the bug i'm worried about is code assuming it will always be http while the documentation does not specify that.

For what it matters to Nix evaluator, this is just (a list of?) strings. The ~~search engine~~ user application decides what to do with them later.

> any derivation can have a meta.homepage attribute. src is a derivation.

Hum... I believe this is not necessarily true.
It's not unusual to point to local files as `src` in Nix expressions.
It happens all the time with parameterized files (just `rg substituteAll`).
And `meta` makes no sense for a local file.
Further, being pedantic, derivations as defined by [Nix language manual](https://nixos.org/manual/nix/stable/language/derivations.html) have only three required attrs: name, system and builder.

Nonetheless, it is better to not "try to be smart".

It is more reliable to let the package writers to populate the `meta.repository` field with such typical `meta.repository = src.meta.homepage` snippets instead of introducing complexity at the core of Nixpkgs and being hit by a clash of planets years later (like _a transient value only reachable by ofborg-eval recursing for derivations_).
