From: "jukremer" <jukremer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: epg
Date: Wed, 17 Apr 2024 14:08:33 +0000
Message-ID: <304727.c2061353323@nixpkgs.nixlore.dev>
In-Reply-To: <304727@nixpkgs.nixlore.dev>
References: <304727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304727#issuecomment-2061353323
X-GitHub-Login: jukremer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I tried so far after reading some tutorials:

`derivation.nix`
```nix
{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
}:

buildNpmPackage rec {
  pname = "epg";
  version = "2023.12.1";

  src = fetchFromGitHub {
    owner = "iptv-org";
    repo = pname;
    rev = "${version}";
    hash = "sha256-4YS7ZscNPPMK0V2U1uDgBKfQa0qSpa3LG0yl1zYkjDA=";
  };

  npmDepsHash = "sha256-D3poXVVq7VfOF9GhDyC9k5MOhsBSVffCokA0HSC5WCU=";

  # The prepack script runs the build script, which we'd rather do in the build phase.
  npmPackFlags = [ "--ignore-scripts" ];

  NODE_OPTIONS = "--openssl-legacy-provider";

  meta = with lib; {
    description = "Utilities for downloading the EPG (Electronic Program Guide) for thousands of TV channels from hundreds of sources.";
    homepage = "https://github.com/iptv-org/epg";
    license = licenses.unlicense;
    maintainers = with maintainers; [ janurskremer ];
  };
}

```
`default.nix`
```nix
{
  pkgs ? import <nixpkgs> { },
}:
pkgs.callPackage ./derivation.nix { }
```
But this fails with a huge npm error.
```
npm ERR! code 1
npm ERR! path /build/source
npm ERR! command failed
npm ERR! command sh -c npm run api:load
...
```
