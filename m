From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wasmer:_5.0.4_=E2=86=92_6.0.0?=
Date: Tue, 03 Jun 2025 17:34:11 +0000
Message-ID: <405782.rc2124499134@nixpkgs.nixlore.dev>
In-Reply-To: <405782.patch.df41b486d0dd@nixpkgs.nixlore.dev>
References: <405782@nixpkgs.nixlore.dev> <405782.patch.df41b486d0dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405782#discussion_r2124499134
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wasmer/default.nix b/pkgs/development/interpreters/wasmer/default.nix
> @@ -57,6 +63,22 @@ rustPlatform.buildRustPackage rec {
>    # Tests are failing due to `Cannot allocate memory` and other reasons
>    doCheck = false;

For me, the build fails because cargo-auditable currently passes the enabled features to all crates in the workspace, which breaks the c-api for some reason (see rust-secure-code/cargo-auditable#124).

For reference, here is the error I am getting:
```
> cargo metadata failure: error: Package `wasmer-c-api v6.0.1 (/build/source/lib/c-api)` does
  not have feature `wasmer-compiler-cranelift`. It has an optional dependency with that
  name, but that dependency uses the "dep:" syntax in the features table, so it does not
  have an implicit feature with that name.
> Dependency `wasmer-compiler-cranelift` would be enabled by these features:
>        - `cranelift`
```

The easiest fix is to add `auditable = false;` here, which is what a few other packages like wasmtime and wasm-tools already do.
