From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgx_ulid: init at 0.2.0
Date: Mon, 06 Jan 2025 17:45:13 +0000
Message-ID: <371463.rc1904453067@nixpkgs.nixlore.dev>
In-Reply-To: <371463.patch.e66f498baf4e@nixpkgs.nixlore.dev>
References: <371463@nixpkgs.nixlore.dev> <371463.patch.e66f498baf4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371463#discussion_r1904453067
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql/pgx_ulid.nix b/nixos/tests/postgresql/pgx_ulid.nix

(possibly out of scope for here, but the resource usage is a problem, not sure whether blocking or not...)

A full VM test is pretty heavy for resource usage.. because we're not running a single VM test, but 10 of them. Running all postgresql related VM tests already takes way too much time / memory right now.

Also VM tests have the downside of not working on darwin, yet, IIRC (this might be outdated, not sure).

I don't see anything specific in those tests that might need a VM test - we could achieve the same with a test based on `postgresqlTestExtension`. There are a few examples of this in other extensions.

Those don't use any expectations, yet - just basic running of SELECT statements. I wonder whether we could extend postgresqlTextExtension to support pgtap-based basic tests.

(there could also be a problem with buildPgrxExtension, not sure if it supports finalAttrs, yet, which we'd need for that)
