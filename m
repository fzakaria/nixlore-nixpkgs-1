From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why go version is 1.23.4 in nixos-unstable when nixos-22-11 has 1.23.5
Date: Wed, 05 Feb 2025 13:19:47 +0000
Message-ID: <378803.c2636837754@nixpkgs.nixlore.dev>
In-Reply-To: <378803@nixpkgs.nixlore.dev>
References: <378803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378803#issuecomment-2636837754
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`staging-*` branches are for packages that cause mass rebuilds because a lot of packages indirectly depend on them. Go is one such package.

`staging-next` merges happen every couple of weeks. Manual testing is generally done on the `staging-next` branch to verify that important packages are working as designed prior to the merge.

The `staging-next-24.11` -> `release-24.11` merges (for stable) (which in this case happened last week in https://github.com/NixOS/nixpkgs/pull/375351) are independent of the `staging-next` -> `master` merges (for unstable), so it's entirely possible for stable to get the newer version before unstable.

Either way, the only thing to do generally is wait (or if you see a package that's broken in the `staging-next` that you can help contribute a fix for, do so).
