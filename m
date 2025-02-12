From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm: don't check aeson
Date: Wed, 12 Feb 2025 18:51:42 +0000
Message-ID: <378618.c2654577489@nixpkgs.nixlore.dev>
In-Reply-To: <378618@nixpkgs.nixlore.dev>
References: <378618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378618#issuecomment-2654577489
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this seems to be because of this:

https://github.com/haskell/aeson/blob/85c2da59d68953e48720e18f632689f385237e58/aeson.cabal#L242-L243

I think what we should do is to add the missing nothunks dependency (in the correct version) to `configuration-ghc-9.2.x.nix`, `configuration-ghc-9.4.x.nix`, `configuration-ghc-9.6.x.nix`. Alternatively, we could disable the checks there.

In any case, this same problem appears in `haskell.packages.ghc96.aeson` etc., so we should fix it at that level.

WDYT?
