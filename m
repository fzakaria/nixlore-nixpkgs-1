From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgx_ulid: init at 0.2.0
Date: Tue, 07 Jan 2025 18:33:28 +0000
Message-ID: <371463.c2575975419@nixpkgs.nixlore.dev>
In-Reply-To: <371463@nixpkgs.nixlore.dev>
References: <371463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371463#issuecomment-2575975419
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this build error for aarch64-darwin:
```
Executing cargo-pgrx buildPhase
   Validating /nix/store/gwc5lnhi8vr99g60kk1ziklkragfyhl2-postgresql-16.6-dev/bin/pg_config
 Initializing data directory at /private/tmp/nix-build-pgx_ulid-0.2.0.drv-5/tmp.wUR0Qd5vUs/data-16
Error:
   0: problem running initdb: "/nix/store/5wcha3xzmj759jcw9rwbk31gp13wj08k-postgresql-16.6/bin/initdb" "--locale=C" "--lc-ctype=UTF-8" "-D" "/private/tmp/nix-b>
      initdb: could not find suitable text search configuration for locale "UTF-8"
      2025-01-07 18:32:12.513 UTC [78697] FATAL:  could not create shared memory segment: Cannot allocate memory
      2025-01-07 18:32:12.513 UTC [78697] DETAIL:  Failed system call was shmget(key=53943773, size=56, 03600).
      2025-01-07 18:32:12.513 UTC [78697] HINT:  This error usually means that PostgreSQL's request for a shared memory segment exceeded your kernel's SHMALL p>
        The PostgreSQL documentation contains more information about shared memory configuration.
      child process exited with exit code 1
      initdb: removing data directory "/private/tmp/nix-build-pgx_ulid-0.2.0.drv-5/tmp.wUR0Qd5vUs/data-16"


Location:
   src/command/init.rs:615

  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ BACKTRACE ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
                                ⋮ 5 frames hidden ⋮
   6: cargo_pgrx::command::init::initdb::h84cb1b3429b7780e
      at <unknown source file>:<unknown line>
   7: cargo_pgrx::command::init::init_pgrx::h8e3998d0b8a026a0
      at <unknown source file>:<unknown line>
   8: <cargo_pgrx::command::init::Init as cargo_pgrx::CommandExecute>::execute::h7658e9d43117ef33
      at <unknown source file>:<unknown line>
   9: <cargo_pgrx::command::pgrx::CargoPgrxSubCommands as cargo_pgrx::CommandExecute>::execute::hee2d01c882098c69
      at <unknown source file>:<unknown line>
  10: cargo_pgrx::main::h3061de081a02c961
      at <unknown source file>:<unknown line>
  11: std::sys::backtrace::__rust_begin_short_backtrace::h1e8f0f6a28220936
      at <unknown source file>:<unknown line>
  12: std::rt::lang_start::{{closure}}::h6cd3b3cdff1d7a96
      at <unknown source file>:<unknown line>
  13: std::rt::lang_start_internal::h60914846c59a19a9
      at <unknown source file>:<unknown line>
  14: _main<unknown>
      at <unknown source file>:<unknown line>

Run with COLORBT_SHOW_HIDDEN=1 environment variable to disable frame filtering.
```
