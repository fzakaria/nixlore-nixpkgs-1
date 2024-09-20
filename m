From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages: some cleanup
Date: Fri, 20 Sep 2024 20:23:50 +0000
Message-ID: <343309.c2364564370@nixpkgs.nixlore.dev>
In-Reply-To: <343309@nixpkgs.nixlore.dev>
References: <343309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343309#issuecomment-2364564370
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will need to point this at staging due to the number of rebuilds. Marked as draft for now.

There are two alternative options to the one I already implemented, I am still considering:
- The hack used by `plv8` (see other comment)
- Provide another variant of pg_config, probably as shell script, which always returns paths to the current derivation. Then use this only for the installPhase via `PG_CONFIG=...`.

The last approach could potentially also work for packages built with `cmake` instead of PGXS.
