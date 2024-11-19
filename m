From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: use a shell script for native `emulator`
Date: Tue, 19 Nov 2024 17:59:46 +0000
Message-ID: <357309.r2446225336@nixpkgs.nixlore.dev>
In-Reply-To: <357309@nixpkgs.nixlore.dev>
References: <357309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357309#pullrequestreview-2446225336
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Haven't tested it myself, but I think this is the best idea if we

1. Allow using `emulator` irrespective of native/cross compilation to make code simpler (i.e. avoid conditionals at usage sites (though I personally think the less emulator the better))
1. want to keep native stdenv tests quick to build without messing with nixpkgs bootstrapping internals which is a) treacherous and b) not really appropriate in `lib` which should be as generic as possible (the emulator logic in here is already pushing it). See e.g. #356979 for a use of `__bootPackages` I'd like to avoid.

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>
