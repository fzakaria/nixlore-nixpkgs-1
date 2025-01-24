From: "johnbchron" <johnbchron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: tailwindcss v4.0
Date: Fri, 24 Jan 2025 21:00:56 +0000
Message-ID: <374004.c2613371768@nixpkgs.nixlore.dev>
In-Reply-To: <374004@nixpkgs.nixlore.dev>
References: <374004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374004#issuecomment-2613371768
X-GitHub-Login: johnbchron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can pick it up again in a few days, but this is what I have so far.

I was following their [`release` workflow](https://github.com/tailwindlabs/tailwindcss/blob/next/.github/workflows/release.yml) since I couldn't find public documentation on their build process.

IIRC the thing I got stuck on was that `bun` is invoked in the [`build` script of the `tailwindcss-standalone` package](https://github.com/tailwindlabs/tailwindcss/blob/next/packages/%40tailwindcss-standalone/scripts/build.ts) but it was completing immediately without doing anything and I couldn't figure out why. 

The rust `dylib` builds, but the last step where `bun` compiles isn't working.

```nix
{
  stdenv,
  fetchFromGitHub,
  writeScriptBin,
  nodejs,
  pnpm_9,
  bun,
  rustc,
  cargo,
  gcc,
  rustPlatform,
}: let
  inherit (stdenv.hostPlatform) system;

  pname = "tailwindcss";
  version = "v4.0.0-beta.9";

  src = fetchFromGitHub {
    owner = "tailwindlabs";
    repo = "tailwindcss";
    tag = version;
    hash = "sha256-jSF/xjftyQjvsjSL7bstZTZ3r4UZfINQ5pm3g6f0UMc=";
  };

  # nix system to rust target "triple"
  rustTargets = {
    aarch64-darwin = "aarch64-apple-darwin";
    aarch64-linux = "aarch64-unknown-linux-gnu";
    armv7l-linux = "armv7-unknown-linux-gnueabihf";
    x86_64-darwin = "x86_64-apple-darwin";
    x86_64-linux = "x86_64-unknown-linux-gnu";
  };
  # not really sure what in twc's build process determines these
  nodeTargets = {
    aarch64-darwin = "darwin-arm64";
    aarch64-linux = "linux-arm64-gnu";
    armv7l-linux = "linux-arm-gnueabihf";
    x86_64-darwin = "darwin-x64";
    x86_64-linux = "linux-x64-gnu";
  };

  pnpmInstallFlags = [ "--filter=!./playgrounds/*" ];
  pnpmDeps = pnpm_9.fetchDeps {
    inherit src pname version;
    inherit pnpmInstallFlags;
    hash = "sha256-VzSkCmJuRB6/nSAtglPUw04Muue5QBk6tAsBd3v2ujY=";
  };

  cargoDeps = rustPlatform.fetchCargoTarball {
    inherit src;
    hash = "sha256-AuMBCjxFlhJnfPKBHJKUDoIRjKqoUAbuI8G33h1VegY=";
  };

  # we have to wrap these because the `node` crate's config specifically names them, not sure why
  # https://github.com/tailwindlabs/tailwindcss/blob/a8c54acaba7d51875bd332163754fb8bc40939a4/crates/node/.cargo/config.toml
  gccWrapper = wrappedName: writeScriptBin wrappedName "${gcc}/bin/gcc $@";
  fakeLinkers = [
    (gccWrapper "aarch64-linux-gnu-gcc")
    (gccWrapper "aarch64-linux-musl-gcc")
    (gccWrapper "arm-linux-gnueabihf-gcc")
  ];
in
  stdenv.mkDerivation {
    inherit src pname version;

    nativeBuildInputs = [
      nodejs pnpm_9 bun

      rustc cargo gcc

      pnpm_9.configHook
      rustPlatform.cargoSetupHook
    ] ++ fakeLinkers;

    inherit pnpmDeps pnpmInstallFlags;
    inherit cargoDeps;

    buildPhase = ''
      runHook preBuild

      pnpm run --filter ./crates/node build

      pnpm run build

      node ./scripts/pre-publish-optimizations.mjs

      node ./scripts/lock-pre-release-versions.mjs

      runHook postBuild
    '';

    # copy all artifacts for debugging
    installPhase = ''
      runHook preInstall

      mkdir $out
      cp -r * $out

      runHook postInstall
    '';
  }
```
