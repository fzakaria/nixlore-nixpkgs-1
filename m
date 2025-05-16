From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deadd-notification-center
Date: Fri, 16 May 2025 18:17:32 +0000
Message-ID: <407249.c2887395050@nixpkgs.nixlore.dev>
In-Reply-To: <407249@nixpkgs.nixlore.dev>
References: <407249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407249#issuecomment-2887395050
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Newer versions of GHC provide a newer version of `mtl`. This version of `mtl` (`mtl>=2.31`) no longer has `Control.Monad.Error` exported. ConfigFile has been patched, see [jgoerzen/configfile/pull/12](https://github.com/jgoerzen/configfile/pull/12). It however has not been published to Hackage, hence nixpkgs hasn't picked up the changes.
> 
> We can wait around for a Hackage release or patch ConfigFile in `pkgs/development/haskell-modules/configuration-common.nix` specifically to support the newer `mtl` (just lift the specific patch from the referenced pull request above).

Well it was already patched in nixpkgs
https://github.com/NixOS/nixpkgs/blob/6d295c7e43b8ceafbac4cca8c224ed067f824835/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix#L153-L165
and pr 12 was merged a long time ago, but version on hackage is still old, looks like need to add the same thing, but for newer ghc
