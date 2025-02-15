From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] haskell.compiler: automatically populate from expressions in pkgs/development/compilers/ghc
Date: Sat, 15 Feb 2025 12:39:17 +0000
Message-ID: <378063.c2660902174@nixpkgs.nixlore.dev>
In-Reply-To: <378063@nixpkgs.nixlore.dev>
References: <378063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378063#issuecomment-2660902174
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went through this PR and I can't spot anything obviously wrong. I didn't check that everything was copy&pasted perfectly, but the 0 rebuilds say so, essentially.

When I read "rules", I immediately thought of hadrian.. and not in a good way :D.

Jokes aside, the one thing I really can't judge is where this falls on the scale between "incredible improvement to maintaining GHC" and "over-engineering". It reduces repetition, but does increase indirection. I'm pretty sure it's easier to add new GHC versions now - but I'm not sure whether it's easier to make other kinds of changes. Maybe it's generally better for maintenance, but I can't really tell.

I guess this lacks an explanation of *why* this should be done, the motivation for change. Is this about decreasing the likelihood of making errors during maintenance? Or is this "just" about reducing the number of chores that need to be done when updating GHC? Or something else?
