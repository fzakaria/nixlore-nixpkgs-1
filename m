From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sea-orm-cli: 1.1.1 -> 1.1.3
Date: Sun, 05 Jan 2025 18:18:00 +0000
Message-ID: <369355.c2571709813@nixpkgs.nixlore.dev>
In-Reply-To: <369355@nixpkgs.nixlore.dev>
References: <369355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369355#issuecomment-2571709813
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: builder for '/nix/store/ygwiyblyg07zfz6wssw385c2c2acddsv-sea-orm-cli-1.1.3.drv' failed with exit code 101;
>        last 25 log lines:
>        > running 7 tests
>        > test commands::migrate::tests::test_create_new_migration ... ok
>        > test commands::migrate::tests::test_update_migrator ... ok
>        > test commands::generate::tests::test_generate_entity_no_protocol - should panic ... ok
>        > test commands::generate::tests::test_generate_entity_no_database_section - should panic ... ok
>        > test commands::generate::tests::test_generate_entity_no_host - should panic ... ok
>        > test commands::generate::tests::test_generate_entity_no_database_path - should panic ... ok
>        > test commands::generate::tests::test_generate_entity_no_password - should panic ... FAILED
>        >
>        > failures:
>        >
>        > ---- commands::generate::tests::test_generate_entity_no_password stdout ----
>        > Connecting to MySQL ...
>        > thread 'commands::generate::tests::test_generate_entity_no_password' panicked at src/commands/generate.rs:341:76:
>        > called `Result::unwrap()` on an `Err` value: Io(Custom { kind: Uncategorized, error: VerboseError { source: Custom { kind: Uncategorized, error: "failed to lookup address information: nodename nor servname provided, or not known" }, message: "could not resolve address `(\"localhost\", 3306)`" } })
>        > note: panic did not contain expected string
>        >       panic message: `"called `Result::unwrap()` on an `Err` value: Io(Custom { kind: Uncategorized, error: VerboseError { source: Custom { kind: Uncategorized, error: \"failed to lookup address information: nodename nor servname provided, or not known\" }, message: \"could not resolve address `(\\\"localhost\\\", 3306)`\" } })"`,
>        >  expected substring: `"called `Result::unwrap()` on an `Err` value: PoolTimedOut"`
>        >
>        > failures:
>        >     commands::generate::tests::test_generate_entity_no_password
>        >
>        > test result: FAILED. 6 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s
>        >
>        > error: test failed, to rerun pass `--lib`
>        For full logs, run 'nix log /nix/store/ygwiyblyg07zfz6wssw385c2c2acddsv-sea-orm-cli-1.1.3.drv'.
> error: 1 dependencies of derivation '/nix/store/wpz19wiysxqh7anssl49hy40fzxrdn1z-review-shell.drv' failed to build
> ```

Probably fixable with `__darwinAllowLocalNetworking` ?
