From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint: 0.48.0 -> 0.49.0 with fixing the checkPhase
Date: Thu, 20 Feb 2025 06:22:32 +0000
Message-ID: <382541.c2670571049@nixpkgs.nixlore.dev>
In-Reply-To: <382541@nixpkgs.nixlore.dev>
References: <382541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382541#issuecomment-2670571049
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also failed in x86_64-darwin, looks unstable.

https://hydra.nixos.org/build/290154325

```
failures:

---- utils::url::test::unsafe_ignore_cert stdout ----
thread 'utils::url::test::unsafe_ignore_cert' panicked at crates/dprint/src/utils/url.rs:433:88:
called `Result::unwrap()` on an `Err` value: Error downloading https://localhost:8063/ - Error: https://localhost:8063/: Connection Failed: Connect error: Connection refused (os error 61)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

However I can't reproduce this on my device. So, I'll send a PR to skip the new check :bow:
