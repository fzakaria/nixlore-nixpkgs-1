From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql.withPackages.pg_config: fix paths
Date: Sat, 07 Jun 2025 21:35:21 +0000
Message-ID: <407920.c2953118491@nixpkgs.nixlore.dev>
In-Reply-To: <407920@nixpkgs.nixlore.dev>
References: <407920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407920#issuecomment-2953118491
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we know more about the potential blast-radius, i.e. other build-systems that fail funnily when getting a symlink instead of a directory from pg_config?

Not really. Omnigres is the only build system that relies on a PostgreSQL *with extensions*. Every other extension we know of builds with a `pg_config` based on `postgresql` directly.

> Isn't it simpler to just continue using the CMake flags mentioned above?

IIRC, they will then fail the same way. The two things are unrelated, I think: CMake needs `pg_config` to return proper paths to be able to remove the two flags. But when it receives the proper paths, it fails *in a different place* with the symlink stuff.

After having thought about this for a while, I think we can just add to `pathsToLink` as mentioned above, this should be fine. `/share/postgresql/extension` is already a real directory and not symlinked, because this is where the extensions are "bundled" by `withPackages`. If, in theory, an extension would provide `timezonesets` or `tsearch_data` (not sure whether any do, ever) then it would "heal" itself as well, for those. So we can just force creating the directory there.
