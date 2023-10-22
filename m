From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: synthetic buildPlatform
Date: Sun, 22 Oct 2023 23:20:47 +0000
Message-ID: <262721.c1774228687@nixpkgs.nixlore.dev>
In-Reply-To: <262721@nixpkgs.nixlore.dev>
References: <262721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262721#issuecomment-1774228687
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Enabling `strictDeps` would get us most of the way there.

`strictDeps` only helps with categorizing dependencies.  If the package itself needs extra flags or environment variables in order to cross-compile that won't help.

For example, if upstream's `configurePhase` assumes it can execute compiled binaries, `strictDeps` won't catch that, but this will.

BTW why isn't `strictDeps` on-by-default at this point?
