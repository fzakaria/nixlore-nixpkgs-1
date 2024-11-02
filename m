From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] postgresql: improve passthru.tests
Date: Sat, 02 Nov 2024 22:53:20 +0000
Message-ID: <352966.c2453217571@nixpkgs.nixlore.dev>
In-Reply-To: <352966@nixpkgs.nixlore.dev>
References: <352966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352966#issuecomment-2453217571
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It just doesn't work for PG 17.

The failure for the anonymizer test will be solved once #345260 is solved. This will make `pg-dump-anon` use pg17. The anonymizer test is kind of special, because it uses the same pg-dump-anon package (based on the default postgresql version) for all pg versions - it's just the anonymizer extension that is matching the pg version. pg-dump-anon with pg16 uses pg_dump v16, which doesn't work with pg17 - thus the test failure.
