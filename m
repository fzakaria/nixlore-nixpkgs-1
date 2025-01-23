From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stract: 0-unstable-2024-09-14 -> 0-unstable-2024-12-11
Date: Thu, 23 Jan 2025 15:51:53 +0000
Message-ID: <376162.c2610183249@nixpkgs.nixlore.dev>
In-Reply-To: <376162@nixpkgs.nixlore.dev>
References: <376162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376162#issuecomment-2610183249
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This currently fails to build with:

```
error: failed to run custom build command for `utoipa-swagger-ui v8.0.3`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/utoipa-swagger-ui-b244f3caaea01521/build-script-build` (exit status: 101)
  --- stdout
  OUT_DIR: /build/source/target/x86_64-unknown-linux-gnu/release/build/utoipa-swagger-ui-eda506390aa385cb/out
  SWAGGER_UI_DOWNLOAD_URL: file:///nix/store/s6w503szg7zk40zm12wdfc7m1d1a2hkx-v5.17.14.zip
  cargo:rerun-if-changed="/nix/store/s6w503szg7zk40zm12wdfc7m1d1a2hkx-v5.17.14.zip"
  start copy to : "/build/source/target/x86_64-unknown-linux-gnu/release/build/utoipa-swagger-ui-eda506390aa385cb/out/s6w503szg7zk40zm12wdfc7m1d1a2hkx-v5.17.14.zip"

  --- stderr
  thread 'main' panicked at /build/stract-vendor/utoipa-swagger-ui-8.0.3/build.rs:168:47:
  called `Result::unwrap()` on an `Err` value: Os { code: 13, kind: PermissionDenied, message: "Permission denied" }
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
```

**Edit:** Fixed from:

https://github.com/NixOS/nixpkgs/blob/2765fc620fbe9d0e2f3af6c1252ee78077309c93/pkgs/by-name/mi/mistral-rs/package.nix#L160-L164
