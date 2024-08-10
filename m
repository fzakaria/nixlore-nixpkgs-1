From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-generate: 0.21.1 -> 0.21.3
Date: Sat, 10 Aug 2024 10:35:31 +0000
Message-ID: <333488.c2280909130@nixpkgs.nixlore.dev>
In-Reply-To: <333488@nixpkgs.nixlore.dev>
References: <333488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333488#issuecomment-2280909130
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the failure here is simple dependecy issue:

```
error: builder for '/nix/store/jr9x8fvwfhxlcpl6jfcnsk146hqk2f2h-cargo-generate-0.21.3.drv' failed with exit code 101;
       last 10 log lines:
       >   HINT: you may need to install a package such as libgit2, libgit2-dev or libgit2-devel.
       >
       >
       >   --- stderr
       >   thread 'main' panicked at /build/cargo-generate-0.21.3-vendor.tar.gz/libgit2-sys/build.rs:39:13:
       >   The environment variable `LIBGIT2_NO_VENDOR` has been set but no compatible system libgit2 could be found.
       >   The build is now aborting. To disable, unset the variable or use `LIBGIT2_NO_VENDOR=0`.
       >
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/jr9x8fvwfhxlcpl6jfcnsk146hqk2f2h-cargo-generate-0.21.3.drv'.
error: 1 dependencies of derivation '/nix/store/jr1l10p1a55gbnwgbp5jyz87mwmcq7zy-review-shell.drv' failed to build
```

Do you want me to resolve this?
