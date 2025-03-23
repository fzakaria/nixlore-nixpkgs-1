From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: always build with JIT enabled
Date: Sun, 23 Mar 2025 20:43:21 +0000
Message-ID: <391950.c2746420190@nixpkgs.nixlore.dev>
In-Reply-To: <391950@nixpkgs.nixlore.dev>
References: <391950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391950#issuecomment-2746420190
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It could be that those packages are using `pg_config` to decide which compiler to call...

Indeed it does: https://github.com/dimitri/pgcopydb/blob/d10558a8b783ee87d6129105725289b9a794db9b/src/bin/pgcopydb/Makefile#L43

This worked so far, because the default `postgresql`, which was the input for those packages, was always using the default compiler on the platform. Only the JIT variants possibly used a different compiler.

We have two options now, I think:
- We can just default to *always* compile with `clang` as mentioned in https://github.com/NixOS/nixpkgs/pull/391950#discussion_r2008366744 and change the reverse dependencies to do the same, or
- We can *always* compile with the default compiler, even when JIT is enabled.

The latter is possible, we can enable JIT with LLVM, even when using `gcc` as the default compiler. There are plenty of examples in the PostgreSQL build farm doing that: https://buildfarm.postgresql.org/cgi-bin/show_status.pl

I assume that `clang` would still be used for some parts of the build (?), so we'd essentially end up with twice the build dependencies (?).

@Ma27 any input / WDYT?
