From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC >= 9.6 TemplateHaskell doesn't work in pkgsStatic
Date: Mon, 10 Feb 2025 20:54:24 +0000
Message-ID: <275304.c2649213429@nixpkgs.nixlore.dev>
In-Reply-To: <275304@nixpkgs.nixlore.dev>
References: <275304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275304#issuecomment-2649213429
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The haskell.nix builder for GHC work around this by sidestepping hadrians build and install process and doing it a bit more explicit.
> 
> https://github.com/input-output-hk/haskell.nix/blob/6eaafcdf04bab7be745d1aa4f74d2cc85700042b/compiler/ghc/default.nix#L787
> 
> I'm not even sure Hadrian can (or should be fixed). The proper solution seems to just bin it outright and build GHC with cabal only.

@angerman I don't understand how this works on the haskell.nix side. Even if you manually force the build of iserv and install it, isn't ghc still built without `-finternal-interpreter` and won't ever attempt to use the internal target code interpreter?
