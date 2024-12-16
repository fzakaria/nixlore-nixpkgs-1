From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: gauntlet
Date: Mon, 16 Dec 2024 20:55:38 +0000
Message-ID: <364534.c2546740194@nixpkgs.nixlore.dev>
In-Reply-To: <364534@nixpkgs.nixlore.dev>
References: <364534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364534#issuecomment-2546740194
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
  protox,
  nodejs,
  openssl,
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

  nativeBuildInputs = [
    nodejs
    cmake
    pkg-config
    protox
  ];

  buildInputs = [
    libxkbcommon
    openssl
  ];
}
```

Got this far but I get an openssl error
