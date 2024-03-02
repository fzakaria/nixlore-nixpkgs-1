From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.TreeSearch: fix build
Date: Sat, 02 Mar 2024 00:23:13 +0000
Message-ID: <292651.r1912364544@nixpkgs.nixlore.dev>
In-Reply-To: <292651@nixpkgs.nixlore.dev>
References: <292651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292651#pullrequestreview-1912364544
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems to be working, let's gooo!
```r
> example(TreeSearch)

TrSrch> data("Lobo", package="TreeTools")

TrSrch> njtree <- TreeTools::NJTree(Lobo.phy)

TrSrch> ## Only run examples in interactive R sessions
TrSrch> if (interactive()) {
TrSrch+   TreeSearch(njtree, Lobo.phy, maxIter = 20, EdgeSwapper = NNISwap)
TrSrch+   TreeSearch(njtree, Lobo.phy, maxIter = 20, EdgeSwapper = RootedSPRSwap)
TrSrch+   TreeSearch(njtree, Lobo.phy, maxIter = 20, EdgeSwapper = TBRSwap)
TrSrch+ }
  - Performing tree search.  Initial score: 231
  - Final score 220 found 1 times after 20 rearrangements.
  - Performing tree search.  Initial score: 231
  - Final score 229 found 3 times after 20 rearrangements.
  - Performing tree search.  Initial score: 231
  - Final score 231 found 0 times after 20 rearrangements.

Phylogenetic tree with 48 tips and 47 internal nodes.

Tip labels:
  Tubiluchus_Priapulida, Cricocosmia, Aysheaia, Siberion, Onychodictyon_ferox, Onychodictyon_gracilis, ...

Rooted; no branch lengths.

```

Reviewed-by: Kupac <Kupac@users.noreply.github.com>
