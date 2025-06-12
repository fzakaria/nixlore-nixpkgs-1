From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.*.ghcWithPackages: Fix on darwin
Date: Thu, 12 Jun 2025 08:21:08 +0000
Message-ID: <415434.c2965612361@nixpkgs.nixlore.dev>
In-Reply-To: <415434@nixpkgs.nixlore.dev>
References: <415434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415434#issuecomment-2965612361
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I confirmed that before #411741, the writers tests were still passing on darwin. Thus, we still have some breakage right now.

That's incorrect. This is a permission problem which seems to only appear in the sandbox. When I checked out that commit before the PR, I fetched the result from cache. When I re-run it, it fails with the same error.

So the writers tests are not a regression, but an existing sandbox-related issue.
