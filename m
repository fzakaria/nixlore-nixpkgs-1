From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.1.10 -> 2.2.1
Date: Fri, 21 Feb 2025 16:18:19 +0000
Message-ID: <383596.c2674982194@nixpkgs.nixlore.dev>
In-Reply-To: <383596@nixpkgs.nixlore.dev>
References: <383596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383596#issuecomment-2674982194
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac @ofalvai I fixed update script using nurl and nix-prefetch-url, nix-hash, but still has build error
```
error: failed to run custom build command for `libsqlite3-sys v0.30.1`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/libsqlite3-sys-377e06a57289c3e1/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-env-changed=LIBSQLITE3_SYS_USE_PKG_CONFIG
  cargo:rerun-if-env-changed=LIBSQLITE3_SYS_BUNDLING

  --- stderr
  sqlite3/sqlite3.h:35:10: fatal error: 'stdarg.h' file not found
  thread 'main' panicked at /build/deno-2.2.1-vendor/libsqlite3-sys-0.30.1/build.rs:620:33:
  could not run bindgen on header sqlite3/sqlite3.h
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
  ```
