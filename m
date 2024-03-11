From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresqlPackages.anonymizer: init at 1.3.1; add me & osnyx to flyingcircus team
Date: Mon, 11 Mar 2024 11:20:53 +0000
Message-ID: <292533.r1927568570@nixpkgs.nixlore.dev>
In-Reply-To: <292533@nixpkgs.nixlore.dev>
References: <292533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292533#pullrequestreview-1927568570
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The compilation of the `postgresqlJitPackages.anonymizer` package fails for me (for all psql versions) with:

```
install -d /nix/store/cdsqi903x9lik27rxh9yxsm5zczwvxyw-postgresql_anonymizer-1.3.1/bin
install -m 0755 bin/pg_dump_anon.sh /nix/store/cdsqi903x9lik27rxh9yxsm5zczwvxyw-postgresql_anonymizer-1.3.1/bin
/nix/store/mb488rr560vq1xnl10hinnyfflcrd51n-coreutils-9.4/bin/install -c -m 644 .//anon.control '/nix/store/cdsqi903x9lik27rxh9yxsm5zczwvxyw-postgresql_anonymizer-1.3.1/share/postgresql/extension/'
/nix/store/mb488rr560vq1xnl10hinnyfflcrd51n-coreutils-9.4/bin/install -c -m 644 .//anon/*  '/nix/store/cdsqi903x9lik27rxh9yxsm5zczwvxyw-postgresql_anonymizer-1.3.1/share/postgresql/extension/anon/'
/nix/store/mb488rr560vq1xnl10hinnyfflcrd51n-coreutils-9.4/bin/install -c -m 755  anon.so '/nix/store/cdsqi903x9lik27rxh9yxsm5zczwvxyw-postgresql_anonymizer-1.3.1/lib/'
/nix/store/mb488rr560vq1xnl10hinnyfflcrd51n-coreutils-9.4/bin/mkdir -p '/nix/store/cdsqi903x9lik27rxh9yxsm5zczwvxyw-postgresql_anonymizer-1.3.1/lib/bitcode/anon'
/nix/store/mb488rr560vq1xnl10hinnyfflcrd51n-coreutils-9.4/bin/mkdir -p '/nix/store/cdsqi903x9lik27rxh9yxsm5zczwvxyw-postgresql_anonymizer-1.3.1/lib/bitcode'/anon/
/nix/store/mb488rr560vq1xnl10hinnyfflcrd51n-coreutils-9.4/bin/install -c -m 644 anon.bc '/nix/store/cdsqi903x9lik27rxh9yxsm5zczwvxyw-postgresql_anonymizer-1.3.1/lib/bitcode'/anon/./
cd '/nix/store/cdsqi903x9lik27rxh9yxsm5zczwvxyw-postgresql_anonymizer-1.3.1/lib/bitcode' && llvm-lto -thinlto -thinlto-action=thinlink -o anon.index.bc anon/anon.bc
/nix/store/4vzal97iq3dmrgycj8r0gflrh51p8w1s-bash-5.2p26/bin/bash: line 1: llvm-lto: command not found
make: *** [/nix/store/8hkjv5idbsal1rf5b8hmc43rx2k0gzqs-postgresql-13.14/lib/pgxs/src/makefiles/pgxs.mk:235: install] Error 127
```

I don't know whether pganon supports JIT at all, but we should either fix that or mark as broken / remove pganon from the jit packages.

Without JIT it lgtm.
