From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leo-lang: init at 3.4.0
Date: Tue, 29 Apr 2025 14:27:08 +0000
Message-ID: <378105.c2839143625@nixpkgs.nixlore.dev>
In-Reply-To: <378105@nixpkgs.nixlore.dev>
References: <378105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378105#issuecomment-2839143625
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference here is the failing output:

```
---- cli::cli::tests::nested_network_dependency_run_test stdout ----

thread 'reqwest-internal-sync-runtime' panicked at /private/tmp/nix-build-leo-lang-2.5.0.drv-0/leo-lang-2.5.0-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

thread 'cli::cli::tests::nested_network_dependency_run_test' panicked at /private/tmp/nix-build-leo-lang-2.5.0.drv-0/leo-lang-2.5.0-vendor/reqwest-0.12.14/src/blocking/client.rs:1354:5:
event loop thread panicked

---- cli::cli::tests::relaxed_shadowing_run_test stdout ----

thread 'reqwest-internal-sync-runtime' panicked at /private/tmp/nix-build-leo-lang-2.5.0.drv-0/leo-lang-2.5.0-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.

thread 'cli::cli::tests::relaxed_shadowing_run_test' panicked at /private/tmp/nix-build-leo-lang-2.5.0.drv-0/leo-lang-2.5.0-vendor/reqwest-0.12.14/src/blocking/client.rs:1354:5:
event loop thread panicked

---- cli::cli::tests::relaxed_struct_shadowing_run_test stdout ----

thread 'reqwest-internal-sync-runtime' panicked at /private/tmp/nix-build-leo-lang-2.5.0.drv-0/leo-lang-2.5.0-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.

thread 'cli::cli::tests::relaxed_struct_shadowing_run_test' panicked at /private/tmp/nix-build-leo-lang-2.5.0.drv-0/leo-lang-2.5.0-vendor/reqwest-0.12.14/src/blocking/client.rs:1354:5:
event loop thread panicked

---- cli::cli::tests::nested_local_dependency_run_test stdout ----

thread 'reqwest-internal-sync-runtime' panicked at /private/tmp/nix-build-leo-lang-2.5.0.drv-0/leo-lang-2.5.0-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.

thread 'cli::cli::tests::nested_local_dependency_run_test' panicked at /private/tmp/nix-build-leo-lang-2.5.0.drv-0/leo-lang-2.5.0-vendor/reqwest-0.12.14/src/blocking/client.rs:1354:5:
event loop thread panicked


failures:
    cli::cli::tests::nested_local_dependency_run_test
    cli::cli::tests::nested_network_dependency_run_test
    cli::cli::tests::relaxed_shadowing_run_test
    cli::cli::tests::relaxed_struct_shadowing_run_test
```

The panicking line of code is inconveniently hidden behind a macro (https://github.com/mullvad/system-configuration-rs/blob/v0.6.1/system-configuration/src/dynamic_store.rs#L154), so I don't know what the precise issue is.

But the fact that the top-level error always mentions "reqwest" (a networking library) suggests it is related to the Darwin networking sandbox.
So the best option would be to disable those tests on Darwin
