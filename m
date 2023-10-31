From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: static compiling rust for aarch64-unknown-linux-musl results in undefined reference to `getauxval'
Date: Tue, 31 Oct 2023 23:07:55 +0000
Message-ID: <264687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264687
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm trying to cross-compile a static build of [nix-index](https://github.com/nix-community/nix-index) from an `x86_64-linux` host for `aarch64-unknown-linux-musl`, but it fails with:

```
  cpu_model.c:(.text.startup.init_cpu_features+0x20): undefined reference to `getauxval'
       >           /nix/store/qmasr7xm8lp9kfjz3z8jsz8xqqnaya6j-aarch64-unknown-linux-musl-binutils-2.40/bin/aarch64-unknown-linux-musl-ld: cpu_model.c:(.text.startup.init_cpu_features+0x2c): undefined reference to `getauxval'
       >           collect2: error: ld returned 1 exit status
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Clone the `nix-index` repo
2. `cargo update` to generate `Cargo.lock`
3. I've tried to simplify the flake to the one below to minimize confounders:

```nix
{
  description = "A files database for nixpkgs";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";

  outputs = {
    self,
    nixpkgs,
  }: let
    inherit (nixpkgs) lib;
    system = "x86_64-linux";
    pkgs = import nixpkgs {
      inherit system;
      config.allowUnsupportedSystem = true;
      crossSystem = {
        system = "aarch64-unknown-linux-musl";
        rustc.config = "aarch64-unknown-linux-musl";
        isStatic = true;
      };
    };
  in {
    packages.${system}.default = pkgs.rustPlatform.buildRustPackage {
      pname = "nix-index";
      inherit ((lib.importTOML ./Cargo.toml).package) version;

      src = lib.sourceByRegex self [
        "(examples|src)(/.*)?"
        ''Cargo\.(toml|lock)''
        ''command-not-found\.sh''
      ];

      cargoLock.lockFile = ./Cargo.lock;

      nativeBuildInputs = [pkgs.pkg-config];
      buildInputs = with pkgs;
        [
          openssl
          openssl.dev
          curl
          sqlite
        ]
        ++ lib.optionals stdenv.isDarwin [darwin.apple_sdk.frameworks.Security];

      # NIX_CFLAGS_COMPILE = "-mno-outline-atomics";
      # RUSTFLAGS = "-C -mno-outline-atomics";

      meta = with lib; {
        description = "A files database for nixpkgs";
        homepage = "https://github.com/nix-community/nix-index";
        license = with licenses; [bsd3];
        maintainers = [maintainers.bennofs];
      };
    };
  };
}
```

### Expected behavior

I'm hoping for a successful cross compilation that looks like a static build when I `file` the output.

### Additional context

I have been able to cross-compile a `hello world` ([example](https://n8henrie.com/2023/09/crosscompile-rust-for-x86-linux-from-m1-mac-with-nix/)), so I'm not sure if this is a problem with a dependency? I've tried scattering `pkgsStatic` and `pkgsMusl` around various places like `buildInputs` without a solution.

There is an existing rustup issue that recommends using `CFLAGS=-mno-outline-atomics`: https://github.com/rust-lang/rustup/issues/3324

In the flake above, I've commented out my attempts to add this to both `NIX_CFLAGS_COMPILE`, which gives the same error, as well as `RUSTFLAGS = "-C -mno-outline-atomics";`, which leads to `>   error: unknown codegen option: -mno-outline-atomics`

### Notify maintainers

teams.rust.members:
@figsoda
@Mic92
@tjni
@Winter
@zowoq

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.59-1-lts, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - channels(n8henrie): `"nixpkgs-22.11"`
 - nixpkgs: `/home/n8henrie/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264687
