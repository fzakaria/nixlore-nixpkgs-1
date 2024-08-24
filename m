From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix pg_config / postgresql headers moved to dev output
Date: Sat, 24 Aug 2024 12:56:54 +0000
Message-ID: <336994.c2308385381@nixpkgs.nixlore.dev>
In-Reply-To: <336994@nixpkgs.nixlore.dev>
References: <336994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336994#issuecomment-2308385381
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my progress so far:

Those build fine:

```
% nix-build \
  -A bacula \
  -A kea \
  -A libdbiDrivers \
  -A opendbx \
  -A php.extensions.pdo_pgsql \
  -A php.extensions.pgsql \
  -A postgresql.pkgs.pgvecto-rs \
  -A postgresql.pkgs.tsja \
  -A python3Packages.psycopg2 \
  -A urweb
/nix/store/b68vblgv13mq6bk353hwndij92m59qhh-bacula-15.0.2
/nix/store/x4kkfadi8n0jpym3ygg03ngvbwfyz09s-kea-2.6.1
/nix/store/dj7abnz6lgfd6hc7dn238dv917mfbc3c-libdbi-drivers-0.9.0
/nix/store/2h42jk5rnn0g0ajisk772bhhmb9d8fbw-opendbx-1.4.6
/nix/store/xgq7y4ai9dvaxnj3xw2yhx4kfiba917g-php-pdo_pgsql-8.2.22
/nix/store/k995lzmnb563c88wv8mlbh6713svbfq6-php-pgsql-8.2.22
/nix/store/v8fjk24j0rak5k9mmmxfwqnci8403bxb-pgvecto-rs-0.2.1
/nix/store/vcj1r0d8ga8yqpccyc68grbqgjsmggfi-tsja-0.5.0
/nix/store/k53cibbyqkirc3k37s8f2xfzjvqsj1mw-python3.12-psycopg2-2.9.9
/nix/store/rhydbammw3w0c2flwffn8ldq019vzkxa-urweb-20200209
```

I also confirmed that they failed before this fix - and if they didn't, I removed the respective flags, because they didn't make a difference anyway.

I am still running `nix-build --argstr system aarch64-darwin -A pgmodeler`, this will take a while. The change in `pgmodeler` is in a darwin-only condition.

Regarding `zammad` see comment above.

The following three are still open for me:

```
postgresql.pkgs.age.tests
postgresql.pkgs.plv8.tests
python3Packages.psycopg
```

I'm not sure whether `python3Packages.psycopg` is supposed to build (or is this the python2 variant?), but it fails early for some dependencies.

The two pg extensions are a bit tricky, I'm looking into them now.
