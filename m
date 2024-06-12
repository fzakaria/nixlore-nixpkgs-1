From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.*: calculate tool path using common function
Date: Wed, 12 Jun 2024 22:05:42 +0000
Message-ID: <319044.c2163979299@nixpkgs.nixlore.dev>
In-Reply-To: <319044@nixpkgs.nixlore.dev>
References: <319044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319044#issuecomment-2163979299
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Kinda wondering whether this function is even Haskell specific.

Usually, we rely on `PATH` for these tools, so the need for such a function is rare. We just deal with absolute paths here because these variables leak into the GHC `settings` file, so GHC immediately works.

We should consider moving away from this when we can arbitrarily manipulate the `settings` file (which I'm working on) or alternatively just add more stuff to the GHC wrapper script. The fundamental flaw with this approach is that we need to know how the CC/bintools wrappers work internally (i.e. what tools are wrapped and which are unwrapped), keeping that updated is a bit of an issue. We'll see if we can use something more boring in the future.
