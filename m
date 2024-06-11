From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.haskellPackages; changing a packages revision doens't update its pkg-db id
Date: Tue, 11 Jun 2024 18:04:20 +0000
Message-ID: <318837.c2161332754@nixpkgs.nixlore.dev>
In-Reply-To: <318837@nixpkgs.nixlore.dev>
References: <318837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318837#issuecomment-2161332754
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package db of globally installed packages is normally just a name without anything, however, in case of the nixpkgs package db it’s a name + suffix

The suffix is from Cabal, nixpkgs doesn't influence the “installed package ID” in any way.

I also want to say that Cabal itself is quite clear on the matter of rebuilds at the moment: A package should only be rebuilt if its source changes or maybe its configuration flags. The source is identified by package name and version.

These assumptions may or may not be wise (disregarding the possibility of patches is clearly not ideal in the face of conventional linux distributions), but they are Cabal's so we need to be careful when changing anything in this regard.
