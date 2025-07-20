From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pkgs/top-level/stage.nix: add crossStdenv
Date: Sun, 20 Jul 2025 11:24:45 +0000
Message-ID: <410056.rc2217771291@nixpkgs.nixlore.dev>
In-Reply-To: <410056.patch.cb8e53e27013@nixpkgs.nixlore.dev>
References: <410056@nixpkgs.nixlore.dev> <410056.patch.cb8e53e27013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410056#discussion_r2217771291
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
> @@ -131,6 +131,17 @@ software floating point emulation.  `libgcc` would be a "target→ *" dependency
> [...]
> +
> +```nix
> +hello.override {
> +  stdenv = crossStdenv.predicated.useLLVM.configs.wasi32-unknown-wasi;
> +}
> +```
> +
> +Note that the `stdenv` is overridden to provide the `wasi32-unknown-wasi` stdenv with the `useLLVM` predicate enabled. It is important to override all runtime dependencies to ensure the package properly cross compiles.

```suggestion
Note that `stdenv` is overridden to provide the `wasi32-unknown-wasi` stdenv with the `useLLVM` predicate enabled.
It is important to override all runtime dependencies to ensure the package properly compiles.
```
