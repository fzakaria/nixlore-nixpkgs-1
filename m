From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.coffea: 2024.2.2 -> 2024.4.1
Date: Wed, 10 Apr 2024 22:51:21 +0000
Message-ID: <303043.c2048561864@nixpkgs.nixlore.dev>
In-Reply-To: <303043@nixpkgs.nixlore.dev>
References: <303043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303043#issuecomment-2048561864
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ERROR dask - ValueError: Must install dask-expr to activate query planning.

Indeed, the [dask](https://github.com/dask/dask) package now has a new dependency: [dask-expr](https://github.com/dask/dask-expr).
They both depend on each other.
I dont kbow what approach is the best to deal with this circular dependency.

It seems to be a `dask-expr` seems to hardly depend on `dask` while `dask` _only_ needs `dask-expr` for some of its features.
I planned to disable the tests in `dask` that are failing because of this...
Would you adopt a `passthru.tests = ...` approach ?
