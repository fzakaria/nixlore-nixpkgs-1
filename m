From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] miniserve: 0.28.0 -> 0.29.0, modernize, adopt
Date: Thu, 05 Jun 2025 00:27:16 +0000
Message-ID: <412193.c2942188550@nixpkgs.nixlore.dev>
In-Reply-To: <412193@nixpkgs.nixlore.dev>
References: <412193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412193#issuecomment-2942188550
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 412193`
Commit: `529d5138d6b582c7530b864ea4e9efecaf669079`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- miniserve

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- miniserve

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- miniserve

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- miniserve

---

Error logs: `x86_64-darwin`

miniserve
<pre>---- archives_are_disabled_when_indexing_disabled stdout ----

thread 'archives_are_disabled_when_indexing_disabled' panicked at tests/fixtures/mod.rs:144:13:
timeout waiting for port 56108
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- test_tar_archives stdout ----

thread 'test_tar_archives' panicked at tests/fixtures/mod.rs:144:13:
timeout waiting for port 56109

failures:
    archives_are_disabled
    archives_are_disabled_when_indexing_disabled
    test_tar_archives

test result: FAILED. 0 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.12s

error: test failed, to rerun pass `--test archive`</pre>

---

Error logs: `aarch64-darwin`

miniserve
<pre>
test archives_are_disabled_when_indexing_disabled ... FAILED
test test_tar_archives ... FAILED
test archives_are_disabled ... FAILED

failures:

---- archives_are_disabled_when_indexing_disabled stdout ----

thread 'reqwest-internal-sync-runtime' panicked at /private/tmp/nix-build-miniserve-0.29.0.drv-0/miniserve-0.29.0-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.

thread 'archives_are_disabled_when_indexing_disabled' panicked at /private/tmp/nix-build-miniserve-0.29.0.drv-0/miniserve-0.29.0-vendor/reqwest-0.12.12/src/blocking/client.rs:1353:5:
event loop thread panicked

---- test_tar_archives stdout ----

thread 'reqwest-internal-sync-runtime' panicked at /private/tmp/nix-build-miniserve-0.29.0.drv-0/miniserve-0.29.0-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.

thread 'test_tar_archives' panicked at /private/tmp/nix-build-miniserve-0.29.0.drv-0/miniserve-0.29.0-vendor/reqwest-0.12.12/src/blocking/client.rs:1353:5:
event loop thread panicked

---- archives_are_disabled stdout ----

thread 'reqwest-internal-sync-runtime' panicked at /private/tmp/nix-build-miniserve-0.29.0.drv-0/miniserve-0.29.0-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

thread 'archives_are_disabled' panicked at /private/tmp/nix-build-miniserve-0.29.0.drv-0/miniserve-0.29.0-vendor/reqwest-0.12.12/src/blocking/client.rs:1353:5:
event loop thread panicked

failures:
    archives_are_disabled
    archives_are_disabled_when_indexing_disabled
    test_tar_archives

test result: FAILED. 0 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.55s

error: test failed, to rerun pass `--test archive`
</pre>
