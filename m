From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postgres service module blocks WAL restoration
Date: Tue, 29 Apr 2025 14:05:00 +0000
Message-ID: <346886.c2839062089@nixpkgs.nixlore.dev>
In-Reply-To: <346886@nixpkgs.nixlore.dev>
References: <346886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346886#issuecomment-2839062089
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To solve this, I think we should do:
- https://github.com/NixOS/nixpkgs/pull/400018#issuecomment-2839020540
- and then implement a "wait until read-write" loop (this can be done with `SELECT pg_is_in_recovery()`)

The timeout concern should be solved that way, because it's a separate unit.

Edit: I'm currently working on a pgBackRest module and the test hits the same issue, so I also have a reproducer.
