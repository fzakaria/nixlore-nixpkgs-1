From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: use ninja for build
Date: Sun, 25 Aug 2024 19:46:27 +0000
Message-ID: <327653.c2308970540@nixpkgs.nixlore.dev>
In-Reply-To: <327653@nixpkgs.nixlore.dev>
References: <327653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327653#issuecomment-2308970540
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`postgresql.pkgs.plv8` is broken on staging after this PR (result of bisect).

Build `postgresql.pkgs.plv8.tests.smoke` and have this error:

```
2024-08-25 16:12:14.274 UTC [23] ERROR:  could not load library "/nix/store/6942cgs90vlz4qrvy8rzpm000rrlssba-postgresql-and-plugins-15.7/lib/plv8-3.2.2.so": /nix/store/6942cgs90vlz4qrvy8rzpm000rrlssba-postgresql-and-plugins-15.7/lib/plv8-3.2.2.so: undefined symbol: _ZNK2v85Value14IsFloat64ArrayEv
```

Any idea why?
