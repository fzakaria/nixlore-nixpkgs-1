From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] postgresql: improve passthru.tests
Date: Sat, 02 Nov 2024 22:39:40 +0000
Message-ID: <352966.c2453214888@nixpkgs.nixlore.dev>
In-Reply-To: <352966@nixpkgs.nixlore.dev>
References: <352966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352966#issuecomment-2453214888
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, in theory this should work quite well now:

- To build all tests for a single version do `postgresql_15_jit.tests`.
- To build all versions for a single test do `nixosTests.postgresql.postgresql-jit`.
- To build a single test for a single version, either `postgresql_12.tests.postgresql-tls-client-cert` or `nixosTests.postgresql.postgresql-tls-client-cert.postgresql_12`.
- To build all tests for all versions do `nixosTests.postgresql`. \*

The same works for each extension individually:
- `postgresql_13.pkgs.wal2json.tests`
- `nixosTests.postgresql.wal2json`

But - there are two problems right now:
- `nixosTests.postgresql.anonymizer` breaks for me, when I test all versions at the same time. Each version alone seems to be no problem, though. Didn't figure out why, yet.
- \* Evaluating `nixosTests.postgresql` takes ages and a **ton** of memory. I wasn't able to make this any faster, yet.
