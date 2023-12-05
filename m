From: "eth3lbert" <eth3lbert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pgroonga's groonga not built with msgpack
Date: Tue, 05 Dec 2023 06:42:45 +0000
Message-ID: <272202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272202
X-GitHub-Login: eth3lbert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Failed to load db with the following setup:

`flake.nix`
```nix
{
  description = "pgroonga-msgpack-issue";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system: {
      devShell = let
        pkgs = import nixpkgs { inherit system; };
        postgres = pkgs.postgresql_15.withPackages (p: [p.pgroonga]);
        PRJ_ROOT = builtins.getEnv "PWD";
        pg-setup = pkgs.writeShellScriptBin "pg-setup" ''
          set -euo pipefail
          export PATH=${postgres}/bin:${pkgs.coreutils}/bin

          # exist if dir already exists
          [[ ! -d "$PGDATA" ]] || exit 0

          echo "initdb..."
          initdb --encoding=UTF8 --no-locale --no-instructions -U ''${PGUSER:-postgres}
          echo "initdb done."

          cat >> "$PGDATA/postgresql.conf" <<EOF
            listen_addresses = '''
            unix_socket_directories = '$PGHOST'
            log_statement = 'all'
          EOF
        '';
        pg-start = pkgs.writeShellScriptBin "pg-start" ''
          set -euo pipefail
          ${pg-setup}/bin/pg-setup
          exec ${postgres}/bin/postgres
        '';
        pg-load = pkgs.writeShellScriptBin "pg-load" ''
          export PATH=${postgres}/bin

          psql < ''${1:-$PRJ_ROOT/db.sql}
        '';
      in pkgs.mkShell {
        buildInputs = [ postgres pg-setup pg-start pg-load ];

        shellHook = ''
          export PRJ_ROOT="${PRJ_ROOT}";
          export PGDATA="${PRJ_ROOT}/.data/postgres";
          export PGHOST="$PGDATA";
          export PGUSER="postgres";

          pg-setup
        '';
      };
    });
}
```
`db.sql`
```pgsql
CREATE EXTENSION IF NOT EXISTS pgroonga;

CREATE TABLE IF NOT EXISTS normalizations (
  target text,
  normalized text
);

CREATE INDEX IF NOT EXISTS pgrn_normalizations_index ON normalizations
 USING pgroonga (target pgroonga_text_term_search_ops_v2,
                 normalized);

INSERT INTO normalizations VALUES ('o', '0');
INSERT INTO normalizations VALUES ('ss', '55');

CREATE TABLE IF NOT EXISTS memos (
  id integer,
  content text
);

CREATE INDEX IF NOT EXISTS pgroonga_memos_index
          ON memos
       USING pgroonga (content)
        WITH (normalizers='
                NormalizerNFKC130,
                NormalizerTable(
                  "normalized", "${table:pgrn_normalizations_index}.normalized",
                  "target", "target"
                )
             ');

INSERT INTO memos VALUES (1, '0123455');
INSERT INTO memos VALUES (2, 'o1234ss');

SELECT * FROM memos WHERE content &@~ 'o123455';
```
This is due to `pgroonga` requires `groonga` with `msgpack`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix develop . --impure
2. pg-start &
3. pg-load

### Expected behavior
Load db without error.
```console
bash-5.2$ pg-load
CREATE EXTENSION
CREATE TABLE
CREATE INDEX
INSERT 0 1
INSERT 0 1
CREATE TABLE
CREATE INDEX
INSERT 0 1
INSERT 0 1
 id | content 
----+---------
  1 | 0123455
  2 | o1234ss
(2 rows)
```
### Additional context
pg-load result:
```console
bash-5.2$ pg-load
CREATE EXTENSION
CREATE TABLE
CREATE INDEX
INSERT 0 1
INSERT 0 1
CREATE TABLE
ERROR:  pgroonga: [option][normalizers][validate] invalid normalizers: <
                NormalizerNFKC130,
                NormalizerTable(
                  "normalized", "${table:pgrn_normalizations_index}.normalized",
                  "target", "target"
                )
             >: [options] MessagePack is required
INSERT 0 1
INSERT 0 1
 id | content 
----+---------
(0 rows)
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.1.0, macOS 14.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - channels(eth3lbert): `""`
 - nixpkgs: `/nix/store/vxyz6n22g6dy11cnr8d7a2017766rfqi-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272202
