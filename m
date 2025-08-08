From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Fri, 08 Aug 2025 10:36:57 +0000
Message-ID: <411958.c3167412263@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-3167412263
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does that sound reasonable? You're most likely more experienced with the codebase, so a little sanity check might help.

It does sound reasonable, yes. I can't say much about that code either, though.

> * if you confirm my assessment, I'd retract the upstream bug report.

Before we retract that, can we do another sanity check in the form of:
- Disable the test-case
- Build with numa enabled on that machine
- Run a replication of the failing test-case manually. I assume this just means starting up a database instance with `initdb` and then running `SELECT COUNT(*) >= 0 AS ok FROM pg_shmem_allocations_numa;` or `SELECT * FROM pg_shmem_allocations_numa;` on it.

Aka, we should confirm that even if we disable the test-case, PostgreSQL will still *actually work* with NUMA enabled.

> * given this is clearly a sandbox thing, we should enable NUMA support and skip the test-case.

Agreed.
 
> * although the answer will probably be won't fix, it might make sense to file a bug against CppNix/Lix for this.

Agreed.
