From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sat, 16 Mar 2024 18:49:27 +0000
Message-ID: <294504.c2002086123@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2002086123
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At this point it might be easier to just:
> [...]
> It might need some more work than that, but you get the gist.

Right. So closure size would still be the same, both run-time and build-time. But it would not be possible to use this kind of `libpq` package accidentally as a server package. `pg_config` and pkg-config would still point to the `postgresql_16` outputs, but that's fine, too. I will certainly give this a try once the other PRs are done.
