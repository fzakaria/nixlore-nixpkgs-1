From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.haskellPackages; changing a packages revision doens't update its pkg-db id
Date: Tue, 11 Jun 2024 16:50:29 +0000
Message-ID: <318837.c2161210000@nixpkgs.nixlore.dev>
In-Reply-To: <318837@nixpkgs.nixlore.dev>
References: <318837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318837#issuecomment-2161210000
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think Cabal (we don't choose it) changes the hash based on name, version, configure flags and hashes of used dependencies (?). I don't see why a revision would warrant a change in the database at all. Cabal itself doesn't know about revisions (it's an extra field not part of the cabal spec as far as I know) since it is introduced/understood by Hackage and cabal-install.

I gathered from Matrix that the revision is used (in your case) to indicate that the package source changed. I think this is wrong according to how Cabal *and* Hackage work: The source of a package may only change between distinct versions, revisions may only change certain *meta* data. This can influence the hash in the package db if before and after different install plans are possible and/or used. If the same install plan is used before and after a revision the hash stays (and should stay) the same.

It could be interesting to make the hash in the package db more like the drv hash of Nix if this is allowed by Cabal/GHC. There may be some pitfalls associated with that, though, at least “unnecessary” rebuilds.
