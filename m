From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustup: 1.26.0 -> 1.27.1
Date: Sat, 10 Aug 2024 16:01:23 +0000
Message-ID: <332809.c2282194500@nixpkgs.nixlore.dev>
In-Reply-To: <332809@nixpkgs.nixlore.dev>
References: <332809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332809#issuecomment-2282194500
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failures on [`aarch64-darwin` (`sandbox = true`)](https://gist.github.com/emilazy/5335e7bad63a36900c600b029494c58f):

```
    suite::cli_misc::custom_toolchain_cargo_fallback_run
    suite::cli_misc::rename_rls_remove
    suite::cli_rustup::rustup_stable_quiet
    suite::cli_self_upd::update_bad_schema
    suite::cli_self_upd::updater_is_deleted_after_running_rustup
    suite::cli_v1::remove_toolchain_then_add_again
```

None of this makes much sense. Nondeterminism? Perhaps we really do need to skip tests on Darwin, after all.
