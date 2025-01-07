From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.{fetchCargoVendor,importCargoLock}: support lockfile v4 escaping
Date: Tue, 07 Jan 2025 17:14:52 +0000
Message-ID: <371795.c2575831367@nixpkgs.nixlore.dev>
In-Reply-To: <371795@nixpkgs.nixlore.dev>
References: <371795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371795#issuecomment-2575831367
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a minimal reproducer:

repro
```nix
with (import (builtins.fetchTarball {
  url = "https://github.com/NixOS/nixpkgs/archive/0402340d487eef0ac6e2e3989d8a9ec962c380ba.tar.gz";
  sha256 = "sha256:0h42w0gq4zl4195rvsa67c1zsfky4crhp2n24108cxqw79bg73if";
}) { });

let
  src = fetchFromGitHub {
    owner = "jsoo1";
    repo = "cargo-vendor-reproducer";
    rev = "main";
    hash = "sha256-7ubp31NkdfUgOv613ZCq+JzwixtoCPXw5oh7w2evxMo=";
  };
in

rustPlatform.buildRustPackage {
  name = "cargo-vendor-reproducer";
  version = "0.1.0";

  inherit src;

  cargoLock = {
    lockFile = "${src}/Cargo.lock";
    outputHashes."tap-1.0.1" = "sha256-n+jLAQKNTi1S1kJMjTjyvnrPpC378Ohh+R6UyvxUluU=";
  };
}
```
```console
$ nix build -L -f repro.nix
cargo-vendor-reproducer> Running phase: unpackPhase
cargo-vendor-reproducer> unpacking source archive /nix/store/n90z34sxshlifsxr6yi79p7lz9ikkffa-source
cargo-vendor-reproducer> source root is source
cargo-vendor-reproducer> Executing cargoSetupPostUnpackHook
cargo-vendor-reproducer> Finished cargoSetupPostUnpackHook
cargo-vendor-reproducer> Running phase: patchPhase
cargo-vendor-reproducer> Executing cargoSetupPostPatchHook
cargo-vendor-reproducer> Validating consistency between /private/tmp/nix-build-cargo-vendor-reproducer.drv-0/source/Cargo.lock and /private/tmp/nix-build-cargo-vendor-reproducer.drv-0/cargo-vendor-dir/Cargo.lock
cargo-vendor-reproducer> Finished cargoSetupPostPatchHook
cargo-vendor-reproducer> Running phase: updateAutotoolsGnuConfigScriptsPhase
cargo-vendor-reproducer> Running phase: configurePhase
cargo-vendor-reproducer> Running phase: buildPhase
cargo-vendor-reproducer> Executing cargoBuildHook
cargo-vendor-reproducer> cargoBuildHook flags: -j 12 --target aarch64-apple-darwin --offline --profile release
cargo-vendor-reproducer> error: failed to load source for dependency `tap`
cargo-vendor-reproducer> Caused by:
cargo-vendor-reproducer>   Unable to update https://github.com/jsoo1/tap.git?branch=jsoo1%2Ftap%2Freproducer%2Fnixpkgs%2Fbug#f5315f0f
cargo-vendor-reproducer> Caused by:
cargo-vendor-reproducer>   can't checkout from 'https://github.com/jsoo1/tap.git': you are in the offline mode (--offline)
error: builder for '/nix/store/fw81s68jb82vaa5pfck9vkpdfd6msw21-cargo-vendor-reproducer.drv' failed with exit code 101;
       last 10 log lines:
       > Running phase: buildPhase
       > Executing cargoBuildHook
       > cargoBuildHook flags: -j 12 --target aarch64-apple-darwin --offline --profile release
       > error: failed to load source for dependency `tap`
       >
       > Caused by:
       >   Unable to update https://github.com/jsoo1/tap.git?branch=jsoo1%2Ftap%2Freproducer%2Fnixpkgs%2Fbug#f5315f0f
       >
       > Caused by:
       >   can't checkout from 'https://github.com/jsoo1/tap.git': you are in the offline mode (--offline)
       For full logs, run 'nix log /nix/store/fw81s68jb82vaa5pfck9vkpdfd6msw21-cargo-vendor-reproducer.drv'.

$ cat $(nix build --print-out-paths --no-link -L -f repro.nix cargoDeps)/tap-1.0.1/.cargo-config
[source."https://github.com/jsoo1/tap.git?branch=jsoo1%2Ftap%2Freproducer%2Fnixpkgs%2Fbug"]
git = "https://github.com/jsoo1/tap.git"
branch = "jsoo1%2Ftap%2Freproducer%2Fnixpkgs%2Fbug"
replace-with = "vendored-sources"
```
And with this PR:
```nix
with (import (builtins.fetchTarball {
  url = "https://github.com/TomaSajt/nixpkgs/archive/50c11e3b2e96c487c2c43f127b9e1b05b6f7c9c3.tar.gz";
  sha256 = "sha256:0s1d3p7981iwr5lv7hj4mxma2gh0jakqiinzm74m48ddv816svsf";
}) { });

let
  src = fetchFromGitHub {
    owner = "jsoo1";
    repo = "cargo-vendor-reproducer";
    rev = "main";
    hash = "sha256-7ubp31NkdfUgOv613ZCq+JzwixtoCPXw5oh7w2evxMo=";
  };
in

rustPlatform.buildRustPackage {
  name = "cargo-vendor-reproducer";
  version = "0.1.0";

  inherit src;

  cargoLock = {
    lockFile = "${src}/Cargo.lock";
    outputHashes."tap-1.0.1" = "sha256-n+jLAQKNTi1S1kJMjTjyvnrPpC378Ohh+R6UyvxUluU=";
  };
}
```
Building this PR does not fix the bug:
```console
$ nix build -L -f repro.nix
cargo-vendor-reproducer> Running phase: unpackPhase
cargo-vendor-reproducer> unpacking source archive /nix/store/n90z34sxshlifsxr6yi79p7lz9ikkffa-source
cargo-vendor-reproducer> source root is source
cargo-vendor-reproducer> Executing cargoSetupPostUnpackHook
cargo-vendor-reproducer> Finished cargoSetupPostUnpackHook
cargo-vendor-reproducer> Running phase: patchPhase
cargo-vendor-reproducer> Executing cargoSetupPostPatchHook
cargo-vendor-reproducer> Validating consistency between /private/tmp/nix-build-cargo-vendor-reproducer.drv-0/source/Cargo.lock and /private/tmp/nix-build-cargo-vendor-reproducer.drv-0/cargo-vendor-dir/Cargo.lock
cargo-vendor-reproducer> Finished cargoSetupPostPatchHook
cargo-vendor-reproducer> Running phase: updateAutotoolsGnuConfigScriptsPhase
cargo-vendor-reproducer> Running phase: configurePhase
cargo-vendor-reproducer> Running phase: buildPhase
cargo-vendor-reproducer> Executing cargoBuildHook
cargo-vendor-reproducer> cargoBuildHook flags: -j 12 --target aarch64-apple-darwin --offline --profile release
cargo-vendor-reproducer> error: failed to load source for dependency `tap`
cargo-vendor-reproducer> Caused by:
cargo-vendor-reproducer>   Unable to update https://github.com/jsoo1/tap.git?branch=jsoo1%2Ftap%2Freproducer%2Fnixpkgs%2Fbug#f5315f0f
cargo-vendor-reproducer> Caused by:
cargo-vendor-reproducer>   can't checkout from 'https://github.com/jsoo1/tap.git': you are in the offline mode (--offline)
error: builder for '/nix/store/fw81s68jb82vaa5pfck9vkpdfd6msw21-cargo-vendor-reproducer.drv' failed with exit code 101;
       last 10 log lines:
       > Running phase: buildPhase
       > Executing cargoBuildHook
       > cargoBuildHook flags: -j 12 --target aarch64-apple-darwin --offline --profile release
       > error: failed to load source for dependency `tap`
       >
       > Caused by:
       >   Unable to update https://github.com/jsoo1/tap.git?branch=jsoo1%2Ftap%2Freproducer%2Fnixpkgs%2Fbug#f5315f0f
       >
       > Caused by:
       >   can't checkout from 'https://github.com/jsoo1/tap.git': you are in the offline mode (--offline)
       For full logs, run 'nix log /nix/store/fw81s68jb82vaa5pfck9vkpdfd6msw21-cargo-vendor-reproducer.drv'.

$ cat $(nix build --no-link --print-out-paths -L -f repro.nix cargoDeps)/tap-1.0.1/.cargo-config
[source."https://github.com/jsoo1/tap.git?branch=jsoo1%2Ftap%2Freproducer%2Fnixpkgs%2Fbug"]
git = "https://github.com/jsoo1/tap.git"
branch = "jsoo1%2Ftap%2Freproducer%2Fnixpkgs%2Fbug"
replace-with = "vendored-sources"

```
