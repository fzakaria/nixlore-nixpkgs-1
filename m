From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresqlPackages: add "asserts" option to postgresqlTestExtensions
Date: Thu, 24 Apr 2025 05:34:59 +0000
Message-ID: <398205.c2826438078@nixpkgs.nixlore.dev>
In-Reply-To: <398205@nixpkgs.nixlore.dev>
References: <398205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398205#issuecomment-2826438078
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says e06b22b25468c790815aa3e6d897e2a4b6047c1f `postgresqlPackages.timescaledb: move test from VM to postgresqlTestExtension` broke tests eval in `master` as:

```
$ NIXPKGS_ALLOW_UNFREE=1 nix-instantiate -A postgresqlPackages.timescaledb_toolkit.tests
error:
       … while evaluating the attribute 'postgresql.timescaledb.passthru.override'
         at nixos/tests/all-tests.nix:1083:3:
         1082|   postgres-websockets = runTest ./postgres-websockets.nix;
         1083|   postgresql = handleTest ./postgresql { };
             |   ^
         1084|   postgrest = runTest ./postgrest.nix;

       error: attribute 'timescaledb' missing
       at pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix:30:13:
           29|     updateScript = nix-update-script { };
           30|     tests = nixosTests.postgresql.timescaledb.passthru.override postgresql;
             |             ^
           31|   };
```
