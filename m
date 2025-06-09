From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql.withPackages.pg_config: fix paths
Date: Mon, 09 Jun 2025 20:08:00 +0000
Message-ID: <407920.c2956894495@nixpkgs.nixlore.dev>
In-Reply-To: <407920@nixpkgs.nixlore.dev>
References: <407920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407920#issuecomment-2956894495
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that `pg_config.nix` does a `replaceVarsWith` for `postgresql-dev = lib.getDev finalPackage`. This is to get the `PGXS` path correct. But the `withPackages` result does not have a dev output, so this returns the default output.

Before this PR, the wrong pg_config returns the right PGXS path:
```
PGXS = /nix/store/578hp6h741gwi4wh1nx6rflsnicp2hwn-postgresql-17.5-dev/lib/pgxs/src/makefiles/pgxs.mk
```

After this PR, the right pg_config returns the wrong PGXS path:
```
PGXS = /nix/store/06ikdy05psn72zbzdrg7yw2difssv11g-postgresql-and-plugins-17.5/lib/pgxs/src/makefiles/pgxs.mk
```

(this just doesn't exist)

I wonder why the build system doesn't fail much earlier.
