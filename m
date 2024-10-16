From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: norisk-client
Date: Wed, 16 Oct 2024 16:47:21 +0000
Message-ID: <348132.c2417381718@nixpkgs.nixlore.dev>
In-Reply-To: <348132@nixpkgs.nixlore.dev>
References: <348132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348132#issuecomment-2417381718
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A big issue with the attempt above is that it heavily uses IFD (import from derivation), which is not allowed inside Nixpkgs. See https://nix.dev/manual/nix/2.24/language/import-from-derivation and [allow-import-from-derivation](https://nix.dev/manual/nix/2.24/command-ref/conf-file.html#conf-allow-import-from-derivation).
You can check if your expression needs IFD by putting `--no-allow-import-from-derivation` after `nix-build`.

`importNpmLock` is IFD, since it needs to parse `package-lock.json` at eval-time, and using `src` for `importCargoLock`'s `lockFile` is also IFD, since the `Cargo.lock` file also needs to be parsed at eval-time.
You can replace `importNpmLock` with `fetchNpmDeps`, however some extra flags needed to be enabled, since this has git-deps.

For `cargoDeps` you could have used `fetchCargoTarball` if it didn't have git-deps.
To avoid IFD inside `importCargoLock` you need to have a copy of the `Cargo.lock` file next to your `.nix` file, so it can be parsed at eval-time.

IFD fine if you don't want do publish it inside nixpkgs.

The other problem was that `cargoRoot` was only placed in the `let in` block. `cargoSetupHook` looks inside `cargoRoot` for the `Cargo.lock`. This way you don't have to `ln -s` anything, and it actually works.

Here's a modified version that doesn't use IFD.

```nix
{
  lib,
  stdenv,
  fetchFromGitHub,

  fetchNpmDeps,
  npmHooks,
  nodejs,

  rustPlatform,
  cargo-tauri,

  pkg-config,
  wrapGAppsHook3,

  openssl,
  libsoup,
  webkitgtk_4_0,
  glib-networking,
}:

stdenv.mkDerivation rec {
  pname = "noriskclient-launcher";
  version = "0.5.10";

  src = fetchFromGitHub {
    owner = "NoRiskClient";
    repo = "noriskclient-launcher";
    rev = "v${version}";
    hash = "sha256-WaDAP7Oy28QY4wKVXYW82wN1wCT3QhkBXeUoEiSIfME=";
  };

  npmDeps = fetchNpmDeps {
    name = "${pname}-${version}-npm-deps";
    inherit src;
    forceGitDeps = true;
    hash = "sha256-Rw8iyvnG0tK5b/tJ5fg5aS7HIvFuDHFRuWSpzAEq8uA=";
  };

  forceGitDeps = true;

  makeCacheWritable = true;

  cargoDeps = rustPlatform.importCargoLock {
    lockFile = ./Cargo.lock;
    outputHashes = {
      "fix-path-env-0.0.0" = "sha256-kSpWO2qMotpsYKJokqUWCUzGGmNOazaREDLjke4/CtE=";
      "tauri-plugin-fs-watch-0.0.0" = "sha256-4Y0Vbd14QWqI3NFcgvfMrXVvGvuA1spXibCXpjHdR9s=";
    };
  };

  cargoRoot = "src-tauri";

  buildAndTestSubdir = cargoRoot;

  nativeBuildInputs = [
    npmHooks.npmConfigHook
    nodejs

    rustPlatform.cargoSetupHook
    cargo-tauri.hook

    pkg-config
    wrapGAppsHook3
  ];

  buildInputs = [
    openssl
    libsoup
    webkitgtk_4_0
    glib-networking
  ];

}
```

This actually built, however it has other in-app issues which I weren't able to figure out. And since it takes a lot of time to build this app I didn't make more attempts at fixing them.
