From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.GeneralizedWendland: added deps to fix build
Date: Fri, 01 Mar 2024 22:21:48 +0000
Message-ID: <289811.r1912177198@nixpkgs.nixlore.dev>
In-Reply-To: <289811@nixpkgs.nixlore.dev>
References: <289811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289811#pullrequestreview-1912177198
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I admit I have no clue what I'm looking at, it looks like the package is working.
```r
> example(choleskyFactory)
chlskF> set.seed(1234)
chlskF> locations <- data.frame(x = runif(10), y = runif(10))
chlskF> theta <- c(0.5,1,1,0,0)
chlskF> dmat <- as.matrix(dist(locations))
chlskF> Sigma <- cov.wendland(dmat, theta)
chlskF> cholFun <- choleskyFactory(chol.args = list())
chlskF> cholD <- cholFun(Sigma)
chlskF> cholFun <- choleskyFactory(chol.args = list(pivot = TRUE))
chlskF> cholD_pivot <- cholFun(Sigma)
chlskF> cholFun <- choleskyFactory(chol.args = list(pivot = "RCM"))
chlskF> cholS_RCM <- cholFun(spam::as.spam(Sigma))
> cholS_RCM
(Upper) Cholesky factor of dimension 10x10 with 30 (row-wise) nonzero elements (
2.88 Kb).
    (The object is supposed to be used with: 'as.spam', 'backsolve', 'forwardsolve', etc.)

Class 'spam.chol.NgPeyton'
```

Reviewed-by: Kupac <Kupac@users.noreply.github.com>
