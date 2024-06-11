From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.haskellPackages; changing a packages revision doens't update its pkg-db id
Date: Tue, 11 Jun 2024 18:00:01 +0000
Message-ID: <318837.c2161325742@nixpkgs.nixlore.dev>
In-Reply-To: <318837@nixpkgs.nixlore.dev>
References: <318837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318837#issuecomment-2161325742
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For us the package db is always installed with ghc, no? + it’s not always just name + version, look at ghc-pkg describe when in a devShell

No, every package-db entry is first and foremost only installed in the package's store path. All of these packages' entries are created by Cabal and have a “installed package ID” hash.

All packages that are bundled with GHC (core packages) are installed in a shared package db in GHC's store path. These packages don't have a hash, just the plain package ID.

For `ghcWithPackages` we create the *illusion* that everything is installed in the same place. You'll see (via readlink) that all packages without a hash stem from GHC.

> I say it should be dependent on the hash of the entire package, that way, we could be sure cabal realises it has to rebuild if nix has been rebuilding the package db

Note also that this only affects `ghcWithPackages` and manually used Cabal. For Nix-built packages we always rebuild when it is necessary. Thus we could, in theory, contemplate to change the package ids (based on drv hashes or similar) in order to get the desired rebuild-behavior. The question is if this is possible at all. Cabal upstream says the hashes are an implementation detail we may or may not be able to change them arbitrarily.
