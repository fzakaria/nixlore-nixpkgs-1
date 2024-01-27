From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] biome: 1.4.1 -> 1.5.3
Date: Sat, 27 Jan 2024 12:02:02 +0000
Message-ID: <283962.c1913134661@nixpkgs.nixlore.dev>
In-Reply-To: <283962@nixpkgs.nixlore.dev>
References: <283962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283962#issuecomment-1913134661
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the build is failing at the check phase.
```
failures:

---- commands::explain::explain_logs stdout ----
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ Snapshot Summary ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Snapshot file: crates/biome_cli/tests/snapshots/main_commands_explain/explain_logs.snap
Snapshot: explain_logs
Source: crates/biome_cli/tests/snap_test.rs:429
────────────────────────────────────────────────────────────────────────────────
Expression: content
────────────────────────────────────────────────────────────────────────────────
-old snapshot
+new results
────────────┬───────────────────────────────────────────────────────────────────
    4     4 │ 
    5     5 │ ```
    6     6 │
    7     7 │ ```block
    8       │-<BIOME_DIR>/biome-logs
          8 │+<TEMP_DIR>/biome-logs
    9     9 │ ```
   10    10 │
────────────┴───────────────────────────────────────────────────────────────────
To update snapshots run `cargo insta review`
Stopped on the first failure. Run `cargo insta test` to run all snapshots.
thread 'commands::explain::explain_logs' panicked at /build/biome-1.5.3-vendor.tar.gz/insta/src/runtime.rs:569:9:
snapshot assertion for 'explain_logs' failed in line 429
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    commands::explain::explain_logs

test result: FAILED. 304 passed; 1 failed; 4 ignored; 0 measured; 0 filtered out; finished in 0.30s
```

However when I test directly on the source, it succeeds.
