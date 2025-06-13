From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql.withPackages.pg_config: fix paths
Date: Fri, 13 Jun 2025 20:57:34 +0000
Message-ID: <407920.c2971664949@nixpkgs.nixlore.dev>
In-Reply-To: <407920@nixpkgs.nixlore.dev>
References: <407920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407920#issuecomment-2971664949
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So my intermediate step of passing the dev output on made things worse. But I have the correct fix now: PGXS just must be stored during the build-process, which also makes a lot more sense than having this specific knowledge in the pg_config script.

Running nixpkgs-review now, but I think that should be all green without the cmake flags (which was the original goal!). We still need the `pathsToLinks` stuff as mentioned in the thread, until omnigres can solve that.

So right now, this PR improves correctness for everyone, removes one workaround for omnigres and adds another for it. So at least a net positive now.

Edit: OK, nixpkgs-review won't work with those rebuilds. But I can rebuild the same packages as before.
