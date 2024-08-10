From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustup: 1.26.0 -> 1.27.1
Date: Sat, 10 Aug 2024 15:44:32 +0000
Message-ID: <332809.c2282190454@nixpkgs.nixlore.dev>
In-Reply-To: <332809@nixpkgs.nixlore.dev>
References: <332809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332809#issuecomment-2282190454
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests that [only fail on `x86_64-darwin` (`sandbox = true`)](https://gist.github.com/emilazy/b8b939d85c0a4ced3ec0c584c0cd3c83):

```
    suite::cli_misc::multi_host_smoke_test
    suite::cli_misc::nightly_backtrack_skips_missing
    suite::cli_misc::rename_rls_before
    suite::cli_misc::run_rls_when_not_installed_for_nightly
    suite::cli_misc::rustc_with_bad_rustup_toolchain_env_var
```

Tests that [only fail on `aarch64-darwin` (`sandbox = relaxed`)](https://gist.github.com/emilazy/82b837a91678aad3bf6ee378c283396f) (after disabling the tests that failed previously but *without* disabling the `x86_64-darwin`‐specific failures):

```
    suite::cli_misc::rustup_failed_path_search
    suite::cli_self_upd::updater_is_deleted_after_running_rustup
    suite::cli_v2::change_override
    suite::cli_v2::install_override_toolchain_from_archive
```

All tests pass on `aarch64-linux`.

I have *no clue* why the Darwin failure sets are disjoint. Tightening the sandbox on `aarch64-darwin` to see if that makes it make any more sense.
