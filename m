From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openmpi: fix build on darwin
Date: Wed, 07 Aug 2024 14:56:40 +0000
Message-ID: <332983.c2273676339@nixpkgs.nixlore.dev>
In-Reply-To: <332983@nixpkgs.nixlore.dev>
References: <332983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332983#issuecomment-2273676339
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Or perhaps disable this substitution for Darwin. I wonder what comes out in those files anyway.
> 
> As is, we can run the whole `postInstall` only on Linux. Unless we have a dawin maintainer who is willing to take of this, I do not see another option.

Yea that might be what we'll do - after all this is meant for cross compilation which I barely imagine people do that even from Linux. Not only that, this is not a regular `build` -> `host` cross compilation related, but rather a `build` -> `target` -> `host` substitution.
