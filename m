From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC >= 9.6 TemplateHaskell doesn't work in pkgsStatic
Date: Sun, 16 Feb 2025 11:54:38 +0000
Message-ID: <275304.c2661396419@nixpkgs.nixlore.dev>
In-Reply-To: <275304@nixpkgs.nixlore.dev>
References: <275304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275304#issuecomment-2661396419
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@angerman](https://github.com/angerman) I don't understand how this works on the haskell.nix side. Even if you manually force the build of iserv and install it, isn't ghc still built without `-finternal-interpreter` and won't ever attempt to use the internal target code interpreter?

@sternenseemann I'm a bit confused. GHC should always be able to accept `-fexternal-interpreter`. I think it defaults to the internal if that is available, and `-fexternal-interpreter` isn't passed. Hence you can always pass `-fexternal-interpreter` for cross compilers (stage 1 or stage 2). Now for musl, where we basically build a ghc with an internal interpreter, yes, we shouldn't need `iserv`. haskell.nix though targets many more cross targets, and as such musl is just a very special case of cross for us. And we primarily tried to work around the insanity of Hadrian.
