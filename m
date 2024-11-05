From: "iphydf" <iphydf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Include Haskell packages documentation only if documentation.doc.enable is set
Date: Tue, 05 Nov 2024 08:02:53 +0000
Message-ID: <316768.c2456482821@nixpkgs.nixlore.dev>
In-Reply-To: <316768@nixpkgs.nixlore.dev>
References: <316768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316768#issuecomment-2456482821
X-GitHub-Login: iphydf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd expect the following to work:

`ghc = haskellPackages.ghcWithPackages.override { installDocumentation = false; } (p: with p; [ ... ]);`

But it doesn't seem to. I'm quite confused about why. https://haskell4nix.readthedocs.io/frequently-asked-questions.html would suggest that this should work.
