From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] postgresql: improve passthru.tests
Date: Sat, 02 Nov 2024 08:58:17 +0000
Message-ID: <352966.c2452926490@nixpkgs.nixlore.dev>
In-Reply-To: <352966@nixpkgs.nixlore.dev>
References: <352966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352966#issuecomment-2452926490
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just one question: what's the recommended way of running tests for all versions now?

Something like `nix-build -A postgresql_12.tests -A postgresql_13.tests ...` I guess...

Hm..

The thing about `nixosTests.postgresql-XXX` (before this change) was that you could test all PG versions, but not run all tests (with one attribute). The thing about passthru tests is, that you can run all tests, but only for a single PG version.

I wonder whether we can somehow have an attribute somewhere, which would make it easy to do both at the same time?
