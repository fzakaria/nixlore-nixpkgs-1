From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.elaborate: fix passing `rust` (more)
Date: Mon, 04 Dec 2023 11:48:09 +0000
Message-ID: <271707.c1838471170@nixpkgs.nixlore.dev>
In-Reply-To: <271707@nixpkgs.nixlore.dev>
References: <271707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271707#issuecomment-1838471170
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change broke `rustc-wasm32`. Here's the error while trying to build rustc:

```
rustc> thread 'main' panicked at 'Target "wasm32-unknown-wasi" does not have a "wasi-root" key', compile.rs:295:17
rustc> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
rustc> Build completed unsuccessfully in 0:00:11
rustc> make: *** [Makefile:12: all] Error 1
```
