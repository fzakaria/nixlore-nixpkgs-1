From: "thielema" <thielema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/75] haskellPackages: update stackage and hackage
Date: Tue, 14 Nov 2023 08:30:14 +0000
Message-ID: <262645.c1809744886@nixpkgs.nixlore.dev>
In-Reply-To: <262645@nixpkgs.nixlore.dev>
References: <262645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262645#issuecomment-1809744886
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Thu, 9 Nov 2023, Dennis Gosnell wrote:

> @thielema
>
>       I have released a work-around in the Haskell bindings to Hackage. The tests of
>       coinor-clp should work, again.
> 
> I didn't update our haskellPackages.coinor-clp version in this PR (and it doesn't look like there
> was a commit fixing it), but it is now compiling correctly.
> 
> My guess is that the underlying COIN-OR/Clp C++ library was updated fixing the problem?

They have fixed something, but I do not know whether they already released 
the fix.

> (Gotta love when QuickCheck in Haskell is able to find problems in the 
> underlying C/C++ libraries :-))

I have actually also found bugs in OpenBLAS this way.

Since QuickCheck tests with random inputs, tests may fail or succeed 
randomly. Since the test failure showed up only after several runs at 
Hydra, I think the failure conditions are not met too often. Thus my 
current guess is, that neither my Haskell work-around nor the COIN/OR fix 
is used but simply the failure conditions are not triggered by accident.
