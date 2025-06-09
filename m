From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql.withPackages.pg_config: fix paths
Date: Mon, 09 Jun 2025 20:18:34 +0000
Message-ID: <407920.c2956924202@nixpkgs.nixlore.dev>
In-Reply-To: <407920@nixpkgs.nixlore.dev>
References: <407920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407920#issuecomment-2956924202
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am able to fix the build failure by passing `postgresql`'s dev output through on `withPackages`. This makes sense, because we want the result of `withPackages` to behave as much as a regular `postgresql` as possible.

This fixes PGXS and also eventually the omnigres build - but unfortunately, omnigres is now confused again about where to find plpython3. To fix that, I need to revert the removal of the cmake flags.

So while the end-result is a much more correct `pg_config` output for `withPackages` (and still something that we should do, because being correct here should avoid problems down the road...) - it's still not satisfying.
