From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc910 05/09 fixes of some packages
Date: Sat, 07 Sep 2024 17:35:49 +0000
Message-ID: <340116.c2336170700@nixpkgs.nixlore.dev>
In-Reply-To: <340116@nixpkgs.nixlore.dev>
References: <340116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340116#issuecomment-2336170700
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eldritch-cookie Do you mind sharing which packages you primarily meant to fix this way?

tbh. maintaining all of these overrides is a bit of a hazzle because of the combination that:
1. the will quickly produce eval errors when new versions are released for any of the overriden packages and
2. when we have no hydra jobs for those overrides we won’t notice these eval errors.

The result would also be that you don’t profit much from this being upstream because when it breaks you and we will only notice once it reaches your deployment.

So I am not heavy set on a policy here, but I‘d generally say we shouldn’t accumulate brittle fixes for packages<->ghc combination for which we don’t have CI. Open for suggestions though.
