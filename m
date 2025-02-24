From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC >= 9.6 TemplateHaskell doesn't work in pkgsStatic
Date: Mon, 24 Feb 2025 20:37:10 +0000
Message-ID: <275304.c2679589553@nixpkgs.nixlore.dev>
In-Reply-To: <275304@nixpkgs.nixlore.dev>
References: <275304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275304#issuecomment-2679589553
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hadrian (at least for 9.8) will still set the internal-interpreter flag for the ghc package, but neglect to build iserv and ghci. Unfortunately, I haven't yet figured out how to get it to build them (even with patching hadrian itself).

I was able to make it build those. Essentially it comes down to: Just tell hadrian that this is **not** a cross build and everything will fall into place. See last commit in #383165, that I just pushed. Still building for all the different versions, but I had a prototype build `pkgsStatic...th-orphans` successfully already.
