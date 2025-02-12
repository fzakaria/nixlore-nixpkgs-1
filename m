From: "b4nst" <b4nst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: moon: Update failure (build error)
Date: Wed, 12 Feb 2025 16:43:04 +0000
Message-ID: <381501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381501
X-GitHub-Login: b4nst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Since at least 21-Jan-2025 22:45, `moon` package updates fail. See [2025-02-02.log](https://nixpkgs-update-logs.nix-community.org/moon/2025-02-02.log) and [2025-01-21.log](https://nixpkgs-update-logs.nix-community.org/moon/2025-01-21.log).

### Steps to reproduce

You can reproduce the issue by locally building the package for moon [latest release](https://github.com/moonrepo/moon/releases/tag/v1.32.4):
```nix
{
  lib,
  rustPlatform,
  fetchFromGitHub,
  darwin,
  stdenv,
  openssl,
  pkg-config,
}:

rustPlatform.buildRustPackage rec {
  pname = "moon";
  version = "1.32.4";

  src = fetchFromGitHub {
    owner = "moonrepo";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-sWG8UF4Fe6LZ5beTbzzrhyfbSrBO0W+PoBT5KT8R3EI=";
  };

  useFetchCargoVendor = true;
  cargoHash = "sha256-tPNLxX+O+125e3kqXvp3x0rjDSHpwLV/kfHj6MyrYGM=";

  env = {
    RUSTFLAGS = "-C strip=symbols";
    OPENSSL_NO_VENDOR = 1;
  };

  buildInputs =
    [ openssl ]
    ++ lib.optionals stdenv.hostPlatform.isDarwin [
      darwin.apple_sdk.frameworks.Security
      darwin.apple_sdk.frameworks.SystemConfiguration
    ];
  nativeBuildInputs = [ pkg-config ];

  # Some tests fail, because test using internet connection and install NodeJS by example
  doCheck = false;

  meta = with lib; {
    description = "Task runner and repo management tool for the web ecosystem, written in Rust";
    mainProgram = "moon";
    homepage = "https://github.com/moonrepo/moon";
    license = licenses.mit;
    maintainers = with maintainers; [ flemzord ];
  };
}
```
### Expected behaviour

Build pass and update succeed

### Screenshots

_No response_

### Relevant log output
```console
moon 1.31.0 -> 1.31.3 https://github.com/moonrepo/moon/releases
attrpath: moon
Checking auto update branch...
No auto update branch exists
[version] 
[version] generic version rewriter does not support multiple hashes
[rustCrateVersion] 
build succeeded unexpectedlystderr did not split as expected full stderr was: 
warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
error: attribute 'originalSrc' in selection path 'moon.originalSrc' not found
stderr did not split as expected full stderr was: 
warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
these 2 derivations will be built:
  /nix/store/lmqh63h0dsikdzl7l3jnhh4haqpy5rgz-moon-1.31.3-vendor.tar.gz.drv
  /nix/store/6i2r5b34h9zxl3r68wnpqa7pqrfx7kvr-moon-1.31.3.drv
building '/nix/store/lmqh63h0dsikdzl7l3jnhh4haqpy5rgz-moon-1.31.3-vendor.tar.gz.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/y7pb5lc9gxk31h6dx76dzh09gplmaaxx-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: buildPhase
error: failed to parse manifest at `/build/source/Cargo.toml`

Caused by:
  feature `edition2024` is required

  The package requires the Cargo feature called `edition2024`, but that feature is not stabilized in this version of Cargo (1.83.0 (5ffbef321 2024-10-29)).
  Consider adding `cargo-features = ["edition2024"]` to the top of Cargo.toml (above the [package] table) to tell Cargo you are opting in to use this unstable feature.
  See https://doc.rust-lang.org/nightly/cargo/reference/unstable.html#edition-2024 for more information about the status of this feature.
error: builder for '/nix/store/lmqh63h0dsikdzl7l3jnhh4haqpy5rgz-moon-1.31.3-vendor.tar.gz.drv' failed with exit code 101;
       last 14 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/y7pb5lc9gxk31h6dx76dzh09gplmaaxx-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: buildPhase
       > error: failed to parse manifest at `/build/source/Cargo.toml`
       >
       > Caused by:
       >   feature `edition2024` is required
       >
       >   The package requires the Cargo feature called `edition2024`, but that feature is not stabilized in this version of Cargo (1.83.0 (5ffbef321 2024-10-29)).
       >   Consider adding `cargo-features = ["edition2024"]` to the top of Cargo.toml (above the [package] table) to tell Cargo you are opting in to use this unstable feature.
       >   See https://doc.rust-lang.org/nightly/cargo/reference/unstable.html#edition-2024 for more information about the status of this feature.
       For full logs, run 'nix log /nix/store/lmqh63h0dsikdzl7l3jnhh4haqpy5rgz-moon-1.31.3-vendor.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/6i2r5b34h9zxl3r68wnpqa7pqrfx7kvr-moon-1.31.3.drv' failed to build
```
### Additional context

I tried adding `cargoPatches` with
```patch
diff --git a/Cargo.toml b/Cargo.toml
index e4be0230d3..38c7aa9cf8 100644
--- a/Cargo.toml
+++ b/Cargo.toml
@@ -1,3 +1,5 @@
+cargo-features = ["edition2024"]
+
 [workspace]
 resolver = "3"
 members = [
```
but obviously this fails because edition2024 is still instable and requires nightly.
Thing is, I don't get in the first place why we need `edition2024`. I'm a bit out of my league with cargo build here, but I saw nowhere in moon the requirement for such a feature.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `""`
 - nixpkgs: `/Users/<username>/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@flemzord
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/381501
