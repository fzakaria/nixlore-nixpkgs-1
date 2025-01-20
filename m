From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libpq: init at 17.2
Date: Mon, 20 Jan 2025 15:58:10 +0000
Message-ID: <359659.c2602777476@nixpkgs.nixlore.dev>
In-Reply-To: <359659@nixpkgs.nixlore.dev>
References: <359659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359659#issuecomment-2602777476
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another eval failure is `pgjwt.tests` in` staging`, I think it's a different place from the previous one:

```
$ nix build --no-link -f. pgjwt.tests
error:
       … while evaluating the attribute 'pgjwt'
         at pkgs/servers/sql/postgresql/ext/pgjwt.nix:26:5:
           25|   passthru.tests = lib.recurseIntoAttrs {
           26|     pgjwt = nixosTests.postgresql.pgjwt.passthru.override postgresql;
             |     ^
           27|

       … while evaluating a branch condition
         at nixos/tests/all-tests.nix:21:5:
           20|   discoverTests = val:
           21|     if isAttrs val
             |     ^
           22|     then

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'pkgs' missing
       at nixos/tests/postgresql/pgjwt.nix:53:29:
           52|   lib.concatMapAttrs (n: p: { ${n} = makeTestFor p; }) (
           53|     lib.filterAttrs (_: p: !p.pkgs.pgjwt.meta.broken) pkgs.postgresqlVersions
             |                             ^
           54|   )
       Did you mean args?
```
