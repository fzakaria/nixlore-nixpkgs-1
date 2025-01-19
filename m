From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libpq: init at 17.2
Date: Sun, 19 Jan 2025 22:24:42 +0000
Message-ID: <359659.c2601045449@nixpkgs.nixlore.dev>
In-Reply-To: <359659@nixpkgs.nixlore.dev>
References: <359659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359659#issuecomment-2601045449
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 546ece569b66f3995839ffe87726177831aca72e `libpq: init at 17.2` broke the `pg-dump-anon.tests` eval in `staging` as:

```
$ nix build --no-link -f. pg-dump-anon.tests
error:
       … while evaluating the attribute 'anonymizer'
         at pkgs/by-name/pg/pg-dump-anon/package.nix:24:54:
           23|
           24|   passthru.tests = { inherit (nixosTests.postgresql) anonymizer; };
             |                                                      ^
           25|

       … while evaluating a branch condition
         at nixos/tests/all-tests.nix:21:5:
           20|   discoverTests = val:
           21|     if isAttrs val
             |     ^
           22|     then

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'pkgs' missing
       at nixos/tests/postgresql/anonymizer.nix:112:29:
          111|   lib.concatMapAttrs (n: p: { ${n} = makeTestFor p; }) (
          112|     lib.filterAttrs (_: p: !p.pkgs.anonymizer.meta.broken) pkgs.postgresqlVersions
             |                             ^
          113|   )
       Did you mean args?
```
