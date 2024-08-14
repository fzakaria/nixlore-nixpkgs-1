From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] squawk: 0.28.0 -> 0.29.0
Date: Wed, 14 Aug 2024 17:59:12 +0000
Message-ID: <334669.c2289485838@nixpkgs.nixlore.dev>
In-Reply-To: <334669@nixpkgs.nixlore.dev>
References: <334669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334669#issuecomment-2289485838
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My coworker reported a build failure for `squawk-0.28` (`linux-x86_64`) on `nixos-24.05` at 4a92571f9207810b559c9eac203d1f4d79830073:

```
nix build github:nixos/nixpkgs/4a92571f9207810b559c9eac203d1f4d79830073#squawk
error: builder for '/nix/store/w6bcnbmf7la8jwwwhxkjlxvv5bmzay3l-squawk-0.28.0.drv' failed with exit code 101;
       last 10 log lines:
       >   process didn't exit successfully: `/build/source/target/release/build/libpg_query-sys-a4abf8d51fce4f5e/build-script-build` (exit status: 101)
       >   --- stdout
       >   cargo:rustc-link-lib=static=pg_query
       >   cargo:rustc-link-search=native=/nix/store/sc8pc35ygdpgx4bqbkisvpr4xjhbbiis-libpg_query-16-5.1.0/lib
       >
       >   --- stderr
       >   thread 'main' panicked at /build/squawk-0.28.0-vendor.tar.gz/proc-macro2/src/fallback.rs:699:9:
       >   "__atomic_wide_counter_struct_(unnamed_at_/nix/store/rzs2mn1lv3dsiyilygfz9vv1p8r36jvn-glibc-2_39-52-dev/include/bits/atomic_wide_counter_h_28_3)" is not a valid Ident
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix-store -l /nix/store/w6bcnbmf7la8jwwwhxkjlxvv5bmzay3l-squawk-0.28.0.drv'.
```

He says that the build on `master` at 84b8b8ec40321d8631c629e5bf441b1d8a72bcd0 for `squawk-0.29` works, so let's backport this to fix the build on `nixos-24.05`.
