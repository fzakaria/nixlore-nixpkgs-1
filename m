From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: replace pg_config with custom script
Date: Thu, 13 Mar 2025 21:16:18 +0000
Message-ID: <388807.c2722709252@nixpkgs.nixlore.dev>
In-Reply-To: <388807@nixpkgs.nixlore.dev>
References: <388807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388807#issuecomment-2722709252
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested cross-compiling extensions to x86_64-freebsd:

47 / 60 extensions build fine
- age :x:
- anonymizer :heavy_check_mark:
- apache_datasketches :heavy_check_mark:
- citus :x:
- h3-pg :heavy_check_mark:
- hypopg :heavy_check_mark:
- jsonb_deep_sum :heavy_check_mark:
- lantern :x:
- periods :heavy_check_mark:
- postgis :x:
- pg_auto_failover :heavy_check_mark:
- pg_byteamagic :heavy_check_mark:
- pg_bigm :heavy_check_mark:
- pg_ed25519 :heavy_check_mark:
- pg_hint_plan :heavy_check_mark:
- pg_ivm :heavy_check_mark:
- pg_libversion :heavy_check_mark:
- pg_rational :heavy_check_mark:
- pg_repack :heavy_check_mark:
- pg_similarity :heavy_check_mark:
- pgaudit :heavy_check_mark:
- pgmq :heavy_check_mark:
- pgroonga :x:
- pgsodium :heavy_check_mark:
- pgsql-http :heavy_check_mark:
- pgvecto-rs :x:
- plpgsql_check :heavy_check_mark:
- plr :x:
- plv8 :x:
- pgjwt :heavy_check_mark:
- cstore_fdw :heavy_check_mark:
- pg_hll :heavy_check_mark:
- pg_cron :heavy_check_mark:
- pg_tle :heavy_check_mark:
- pg_topn :heavy_check_mark:
- pg_net :heavy_check_mark:
- pg-gvm :x:
- pg-semver :heavy_check_mark:
- pgtap :heavy_check_mark:
- smlar :heavy_check_mark:
- system_stats :x:
- temporal_tables :heavy_check_mark:
- timescaledb :heavy_check_mark:
- timescaledb-apache :heavy_check_mark:
- timescaledb_toolkit :x:
- tds_fdw :heavy_check_mark:
- pgrouting :heavy_check_mark:
- pgx_ulid :x:
- pg_partman :heavy_check_mark:
- pg_relusage :heavy_check_mark:
- pg_roaringbitmap :heavy_check_mark:
- pg_safeupdate :heavy_check_mark:
- pg_squeeze :heavy_check_mark:
- pg_uuidv7 :heavy_check_mark:
- repmgr :heavy_check_mark:
- rum :heavy_check_mark:
- sqlite_fdw :heavy_check_mark:
- tsja :x:
- wal2jon :heavy_check_mark:
- pgddl :heavy_check_mark:

Of course, this doesn't really say much about the quality of this PR, but the basics are certainly working fine: `pg_config` is used successfully for cross-compiling.

Edit: And it also doesn't say anything about whether any of that actually *runs* - I can't test this at all.
