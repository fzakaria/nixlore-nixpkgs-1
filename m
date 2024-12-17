From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: gauntlet
Date: Tue, 17 Dec 2024 17:54:54 +0000
Message-ID: <364534.c2549195973@nixpkgs.nixlore.dev>
In-Reply-To: <364534@nixpkgs.nixlore.dev>
References: <364534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364534#issuecomment-2549195973
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You might need to set `env.OPENSSL_NO_VENDOR = true;`

Thanks, this helped though I have another error, seems like the server project fails to build with some errors, this is how far I've gotten with it so far 
```nix
{
  lib,
  callPackage,
  fetchFromGitHub,
  rustPlatform,
  fetchNpmDeps,
  cmake,
  pkg-config,
  libxkbcommon,
  protobuf_29,
  nodejs,
  openssl,
  npmHooks,
  librusty_v8 ? callPackage ./librusty_v8.nix {
    inherit (callPackage ./fetchers.nix { }) fetchLibrustyV8;
  },
}:

rustPlatform.buildRustPackage rec {
  pname = "gauntlet";
  version = "11";

  src = fetchFromGitHub {
    owner = "project-gauntlet";
    repo = "gauntlet";
    rev = "refs/tags/v${version}";
    hash = "sha256-lptkIUu0lutRGv1S16dPbQoQWyLlqUAfEhRJNJe57cY=";
  };

  npmDeps = fetchNpmDeps {
    name = "${pname}-${version}-npm-deps";
    inherit src;
    forceGitDeps = true;
    hash = "sha256-ZaVtPKunssM2PFgvy3dxZ5+RCWZGtVxVLXASJemFv50=";
  };

  useFetchCargoVendor = true;
  cargoHash = "sha256-BD2aLix7ndTK2M3FvGfzQp3Ec4FRy0aP4BmKl55IndU=";

  # The v8 package will try to download a `librusty_v8.a` release at build time to our read-only filesystem
  # To avoid this we pre-download the file and export it via RUSTY_V8_ARCHIVE
  env.RUSTY_V8_ARCHIVE = librusty_v8;
  env.OPENSSL_NO_VENDOR = true;

  nativeBuildInputs = [
    nodejs
    cmake
    pkg-config
    protobuf_29
    npmHooks.npmConfigHook
  ];

  buildInputs = [
    libxkbcommon
    openssl
  ];
}
```

Error log 
```rust
warning: `client` (lib) generated 34 warnings (run `cargo fix --lib -p client` to apply 23 suggestions)
error: couldn't read `/build/source/rust/server/../../js/react_renderer/dist/prod/renderer.js`: No such file or directory (os error 2)
   --> rust/server/src/plugins/js/mod.rs:415:32
    |
415 |     ("gauntlet:renderer:prod", include_str!(concat!(env!("CARGO_MANIFEST_DIR"), "/../../js/react_renderer/dist/prod/renderer.js"))),
    |                                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: this error originates in the macro `include_str` (in Nightly builds, run with -Z macro-backtrace for more info)

error: couldn't read `/build/source/rust/server/../../js/react_renderer/dist/dev/renderer.js`: No such file or directory (os error 2)
   --> rust/server/src/plugins/js/mod.rs:416:31
    |
416 |     ("gauntlet:renderer:dev", include_str!(concat!(env!("CARGO_MANIFEST_DIR"), "/../../js/react_renderer/dist/dev/renderer.js"))),
    |                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: this error originates in the macro `include_str` (in Nightly builds, run with -Z macro-backtrace for more info)

error: couldn't read `/build/source/rust/server/../../js/react/dist/prod/react.production.min.js`: No such file or directory (os error 2)
   --> rust/server/src/plugins/js/mod.rs:417:29
    |
417 |     ("gauntlet:react:prod", include_str!(concat!(env!("CARGO_MANIFEST_DIR"), "/../../js/react/dist/prod/react.production.min.js"))),
    |                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: this error originates in the macro `include_str` (in Nightly builds, run with -Z macro-backtrace for more info)

error: couldn't read `/build/source/rust/server/../../js/react/dist/dev/react.development.js`: No such file or directory (os error 2)
   --> rust/server/src/plugins/js/mod.rs:418:28
    |
418 |     ("gauntlet:react:dev", include_str!(concat!(env!("CARGO_MANIFEST_DIR"), "/../../js/react/dist/dev/react.development.js"))),
    |                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: this error originates in the macro `include_str` (in Nightly builds, run with -Z macro-backtrace for more info)

error: couldn't read `/build/source/rust/server/../../js/react/dist/prod/react-jsx-runtime.production.min.js`: No such file or directory (os error 2)
   --> rust/server/src/plugins/js/mod.rs:419:41
    |
419 | ...me:prod", include_str!(concat!(env!("CARGO_MANIFEST_DIR"), "/../../js/react/dist/prod/react-jsx-runtime.production.min.js"))),
    |              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: this error originates in the macro `include_str` (in Nightly builds, run with -Z macro-backtrace for more info)

error: couldn't read `/build/source/rust/server/../../js/react/dist/dev/react-jsx-runtime.development.js`: No such file or directory (os error 2)
   --> rust/server/src/plugins/js/mod.rs:420:40
    |
420 | ...ntime:dev", include_str!(concat!(env!("CARGO_MANIFEST_DIR"), "/../../js/react/dist/dev/react-jsx-runtime.development.js"))),
    |                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: this error originates in the macro `include_str` (in Nightly builds, run with -Z macro-backtrace for more info)

error: couldn't read `/build/source/rust/server/../../js/core/dist/init.js`: No such file or directory (os error 2)
   --> rust/server/src/plugins/js/mod.rs:421:23
    |
421 |     ("gauntlet:core", include_str!(concat!(env!("CARGO_MANIFEST_DIR"), "/../../js/core/dist/init.js"))),
    |                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: this error originates in the macro `include_str` (in Nightly builds, run with -Z macro-backtrace for more info)

error: couldn't read `/build/source/rust/server/../../js/api/dist/gen/components.js`: No such file or directory (os error 2)
   --> rust/server/src/plugins/js/mod.rs:422:33
    |
422 |     ("gauntlet:api-components", include_str!(concat!(env!("CARGO_MANIFEST_DIR"), "/../../js/api/dist/gen/components.js"))),
    |                                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: this error originates in the macro `include_str` (in Nightly builds, run with -Z macro-backtrace for more info)

error: couldn't read `/build/source/rust/server/../../js/api/dist/hooks.js`: No such file or directory (os error 2)
   --> rust/server/src/plugins/js/mod.rs:423:28
    |
423 |     ("gauntlet:api-hooks", include_str!(concat!(env!("CARGO_MANIFEST_DIR"), "/../../js/api/dist/hooks.js"))),
    |                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: this error originates in the macro `include_str` (in Nightly builds, run with -Z macro-backtrace for more info)

error: couldn't read `/build/source/rust/server/../../js/api/dist/helpers.js`: No such file or directory (os error 2)
   --> rust/server/src/plugins/js/mod.rs:424:30
    |
424 |     ("gauntlet:api-helpers", include_str!(concat!(env!("CARGO_MANIFEST_DIR"), "/../../js/api/dist/helpers.js"))),
    |                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: this error originates in the macro `include_str` (in Nightly builds, run with -Z macro-backtrace for more info)

error: proc macro panicked
  --> rust/server/src/plugins/mod.rs:38:18
   |
38 |     ("gauntlet", include_dir!("$CARGO_MANIFEST_DIR/../../bundled_plugins/gauntlet/dist")),
   |                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |
   = help: message: "/build/source/rust/server/../../bundled_plugins/gauntlet/dist" is not a directory
   ```
