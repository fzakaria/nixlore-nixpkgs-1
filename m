From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libpq: init at 17.2
Date: Sun, 19 Jan 2025 11:42:42 +0000
Message-ID: <359659.c2600823523@nixpkgs.nixlore.dev>
In-Reply-To: <359659@nixpkgs.nixlore.dev>
References: <359659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359659#issuecomment-2600823523
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After re-reading [#294504 (comment)](https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-1987309421) I'm not sure if I consider the status quo that bad: packages like psycopg or pdo_pgsql only depend on the lib output at runtime which is effectively libpq already. The static build seems to produce static libraries successfully as well nowadays. Regarding dependency concerns, one may still work with `outputChecks`.

Dependencies come into play whenever we need to (re-)build. For us the most relevant case is the one inside nixpkgs - where we discuss how to speed up merging to master etc.

However, there's more: Yes, postgresql builds in pkgsStatic now. But it still carries more dependencies. All of which might need to be rebuild when you're trying to actually cross-compile libpq. The whole cross-compilation thing was brought up repeatedly, e.g. in https://github.com/NixOS/nixpkgs/issues/61580#issuecomment-1565609703.

> hoping that we didn't discuss this before and I just didn't find the thread again

Essentially most of the discussion in #61580 is exactly about this. I'd summarize this as: *many* are for a split, *few* are for no split. Although, to be fair those numbers are certainly without considering the facts that the outputs are now split and pkgsStatic actually builds....

... that is, it builds on Linux.

One example why `libpq` is a good idea:

Try building `pkgsStatic.libpq` and `pkgsStatic.postgresql` on **darwin**. libpq succeeds\* - and is fairly quick to build, because of fewer dependencies. Building the full postgresql pulls in some other dependencies, takes **a lot longer** - and then the build eventually fails while building a static perl.\*\*

\* which in itself is quite a :partying_face: moment for me!
\*\* the fact that it tries to build a static perl is stupid somehow, it shouldn't need that imho. It also tries to build static variants of some build tools like autoconf and automake.. - but the point is still valid: Getting the full postgresql build to work on non-hydra-built-platforms is a lot more complex.
