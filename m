From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.time-compat: always disable tests
Date: Sun, 18 May 2025 12:32:43 +0000
Message-ID: <408362.c2888964513@nixpkgs.nixlore.dev>
In-Reply-To: <408362@nixpkgs.nixlore.dev>
References: <408362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408362#issuecomment-2888964513
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should target staging (or haskell-updates).

Since the test suite is using tasty, we can actually just disable the precision tests via the [-p flag](https://hackage.haskell.org/package/tasty#patterns) like this, for example:

https://github.com/NixOS/nixpkgs/blob/63fa397da610df64cc5fb5f1e551e2a61b638163/pkgs/development/haskell-modules/configuration-common.nix#L3161-L3181
