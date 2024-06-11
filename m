From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.haskellPackages; changing a packages revision doens't update its pkg-db id
Date: Tue, 11 Jun 2024 18:12:08 +0000
Message-ID: <318837.c2161344855@nixpkgs.nixlore.dev>
In-Reply-To: <318837@nixpkgs.nixlore.dev>
References: <318837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318837#issuecomment-2161344855
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Im challenging exactly that assumption and I wonder whether we can do something about it! :)

We are a distribution, i.e. we package software, may it be flawed or not. In the spirit of that we should always determine if what we want to change is “permissible” or not.

So: Before we decide to do anything, we should determine if we may arbitrarily change package ids in a package db. Ideally, this would be possible via `ghc-pkg`. We then should also consult Cabal upstream whether it relies on the specificity of package ids, i.e. it could be possible that cabal-install checks for the presence of certain (calculated package ids) in the database in certain situations which would make changing the ids problematic.
