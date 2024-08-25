From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stalwart-mail: package and configure webadmin
Date: Sun, 25 Aug 2024 12:42:21 +0000
Message-ID: <314820.c2308818832@nixpkgs.nixlore.dev>
In-Reply-To: <314820@nixpkgs.nixlore.dev>
References: <314820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314820#issuecomment-2308818832
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like "trunk" is trying to fetch dependencies from crates.io during build time 👀
```
error: builder for '/nix/store/q51v2c128i57g7kknsa3d2gva3i2ccm4-stalwart-mail-0.1.10.drv' failed with exit code 134;
       last 10 log lines:
       > Executing cargoSetupPostPatchHook
       > Validating consistency between /build/source/Cargo.lock and /build/stalwart-mail-0.1.10-vendor.tar.gz/Cargo.lock
       > Finished cargoSetupPostPatchHook
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > thread '<unnamed>' panicked at /build/trunk-0.20.3-vendor.tar.gz/crates_io_api/src/async_client.rs:136:14:
       > called `Result::unwrap()` on an `Err` value: reqwest::Error { kind: Builder, source: Os { code: 2, kind: NotFound, message: "No such file or directory" } }
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > /nix/store/hix7sl0wxajb5aq14afjdvzc3w0i8b14-stdenv-linux/setup: line 1703:    52 Aborted                 (core dumped) trunk build --release
       For full logs, run 'nix log /nix/store/q51v2c128i57g7kknsa3d2gva3i2ccm4-stalwart-mail-0.1.10.drv'.
```
