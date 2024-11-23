From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresqlPackages.pgvecto-rs: 0.3.0 -> 0.4.0
Date: Sat, 23 Nov 2024 10:45:52 +0000
Message-ID: <357677.r2456386269@nixpkgs.nixlore.dev>
In-Reply-To: <357677@nixpkgs.nixlore.dev>
References: <357677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357677#pullrequestreview-2456386269
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

That fixes cargo-pgrx on darwin for me, yes.

timescaledb_toolkit is still broken on darwin, but that's the same on master. In fact it's for the same reason as pgvecto-rs - because cargo-pgrx tries setup a PostgreSQL server listening on localhost in the buildPhase. That fails in the sandbox.

Fixing that is out of scope for this PR, I guess.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
