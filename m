From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: bring back buildPython*.override
Date: Fri, 24 Oct 2025 20:49:00 +0000
Message-ID: <366593.c3444866902@nixpkgs.nixlore.dev>
In-Reply-To: <366593@nixpkgs.nixlore.dev>
References: <366593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366593#issuecomment-3444866902
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change, together with another change only present on staging, causes evaluation of `pkgsCross.ghcjs.buildPackages.jre` to fail. This is quite important since it breaks evaluation of GHC in that package set which is the whole point of `pkgsCross.ghcjs`. The strictness introduced by the `//` appears to be the culprint. I've proposed a fix at #455362  (though I can't guarantee a similar issue won't crop up again).
