From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-hypervisor: 40.0 -> 41.0
Date: Mon, 26 Aug 2024 09:41:28 +0000
Message-ID: <335118.c2309790696@nixpkgs.nixlore.dev>
In-Reply-To: <335118@nixpkgs.nixlore.dev>
References: <335118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335118#issuecomment-2309790696
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failed on hydra `x86_64-linux` after update:
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.cloud-hypervisor.x86_64-linux
https://hydra.nixos.org/build/269974308

On current `nixos-unstable` and `master` it builds successfully for me:
Log: https://gist.github.com/ghpzin/194f142767892fb102640f4d906ce2aa
```text
nix-build -A cloud-hypervisor                                                                                                                                                                                       Finished at 12:37:56 after 2s
/nix/store/qajp88hgmj5az51f4fcjr16ni08bnvnp-cloud-hypervisor-41.0
```
So that test is either flaky or there is something hydra-specific:
```text
failures:

---- tests::test_rate_limiter_overconsumption stdout ----
thread 'tests::test_rate_limiter_overconsumption' panicked at rate_limiter/src/lib.rs:867:9:
assertion failed: l.event_handler().is_ok()
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    tests::test_rate_limiter_overconsumption

test result: FAILED. 17 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.00s
```
