From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Sun, 10 Mar 2024 16:53:07 +0000
Message-ID: <292993.c1987292865@nixpkgs.nixlore.dev>
In-Reply-To: <292993@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#issuecomment-1987292865
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, there's really no other way to trick git into detecting the change otherwise? :/

Nope, pretty sure there isn't.

> I mean, we're trading the ability to bisect postgresql here. That said, I think it should be possible to fix the issue with the other rename by `callPackage`ing `postgresql/generic.nix` in the first commit, right?

Ah, I see what you're after. We could make the first of the two commits evaluate properly, if we'd move everything in `ext/` into `ext/ext/` - and then move them back on the next commit. Since those files would not be changed at all, git should go over it transparently - but it would still be possible to evaluate the postgresql package on every commit.
