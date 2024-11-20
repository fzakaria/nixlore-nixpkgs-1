From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: use pandoc 3.5
Date: Wed, 20 Nov 2024 22:59:02 +0000
Message-ID: <357687.c2489703461@nixpkgs.nixlore.dev>
In-Reply-To: <357687@nixpkgs.nixlore.dev>
References: <357687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357687#issuecomment-2489703461
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's copied from the auto-generated hackage repo file. `pandoc_3_5` exists in the set already but doesn't build because the inputs resolve to the default older versions instead of the latest versions that pandoc 3.5 needs.  `haskell-packages.nix` overrides the default version where needed until pandoc-cli builds correctly. Biggest issue to work through was version requirements from other packages (e.g `typst >= 1.0 < 2.0 required`, etc) so just adding the new version to the package set didn't seem to be enough.

Happy to try something else if this isn't the best way forward.

Edit: I'll check if the suggestion from @maralorn works. I seem to recall having difficulty with it, but was maybe doing something wrong.
