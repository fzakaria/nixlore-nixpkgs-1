From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libpq: init at 17.2
Date: Sat, 15 Feb 2025 17:25:46 +0000
Message-ID: <359659.c2661013976@nixpkgs.nixlore.dev>
In-Reply-To: <359659@nixpkgs.nixlore.dev>
References: <359659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359659#issuecomment-2661013976
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the `pg_config` that `libpq` is shipping is returning this:

```
LIBDIR = /nix/store/97j7bkcdbjl2fa3k1ngydkzln6m62kj8-libpq-17.2-dev/lib
```

We'll essentially need the same as for `postgresql`'s pg_config, where we do this: https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/sql/postgresql/pg_config.sh

I originally intended to not ship pg_config in libpq at all and rely entirely on pkg-config instead. But that didn't work out well, too many packages needed pg_config. Odd, that they still worked, given that it returns the wrong LIBDIR.

>  The `.pc` file correctly prescribes `out` as `libdir`, though.

Ultimately, this means that in your case pkg-config seems not to be used, but pg_config is.

I found https://github.com/sgrif/pq-sys?tab=readme-ov-file#building, which mentions that `pg_config --libdir` is used as the last place to look at, but that doesn't really explain why pq-sys builds fine for you. Or maybe it does?
