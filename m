From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: synthetic buildPlatform
Date: Mon, 23 Oct 2023 01:35:43 +0000
Message-ID: <262721.c1774298728@nixpkgs.nixlore.dev>
In-Reply-To: <262721@nixpkgs.nixlore.dev>
References: <262721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262721#issuecomment-1774298728
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revised version of now-hidden previous comment.

> It was too much work and is even more work now 😓

How about requiring an explicit `strictDeps` as part of the migration to `by-name`?

The migration causes massive merge conflicts anyways, which is the main argument against a treewide script that inserts `strictDeps=false` into every derivation.

> Not to mention all the out-of-tree mkDerivation calls

We could use `lib.warn` for a release cycle to alert those users.

I still think synthetic buildPlatform is the long-term fix, getting `strictDeps` on by default is a good first step towards that.
