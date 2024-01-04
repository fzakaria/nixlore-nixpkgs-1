From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lemmy-{server,ui}:_0.18.5_=E2=86=92_0.19.1?=
Date: Thu, 04 Jan 2024 11:43:05 +0000
Message-ID: <274794.c1876960288@nixpkgs.nixlore.dev>
In-Reply-To: <274794@nixpkgs.nixlore.dev>
References: <274794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274794#issuecomment-1876960288
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a different issue actually. This is the output from our failure:

```
running 2 tests
test scheduled_tasks::tests::test_nodeinfo ... ignored
test session_middleware::tests::test_session_auth ... FAILED

failures:

---- session_middleware::tests::test_session_auth stdout ----
thread 'session_middleware::tests::test_session_auth' panicked at crates/utils/src/settings/mod.rs:20:20:
Failed to load settings file, see documentation (https://join-lemmy.org/docs/en/administration/configuration.html): LemmyError { message: Unknown("No such file or directory (os error 2)"), inner: No such file or directory (os error 2), context: SpanTrace [] }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    session_middleware::tests::test_session_auth

test result: FAILED. 0 passed; 1 failed; 1 ignored; 0 measured; 0 filtered out; finished in 0.00s
```
As far as I understand it, something should be fixed in `nixos/tests/lemmy.nix` or `pkgs/servers/web-apps/lemmy/server.nix` to make sure a settings file is available in the location where the tests expect them, but I'm afraid I don't have the time to dive into it.
