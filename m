From: "myclevorname" <myclevorname@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: N-Link
Date: Wed, 13 Nov 2024 12:10:41 +0000
Message-ID: <355438.c2473434522@nixpkgs.nixlore.dev>
In-Reply-To: <355438@nixpkgs.nixlore.dev>
References: <355438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355438#issuecomment-2473434522
X-GitHub-Login: myclevorname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want this to be packaged too, but when I tried to build it, I got the `error:0308010C:digital envelope routines::unsupported` error. I then checked [the CI](https://github.com/lights0123/n-link/blob/0472908ef4961e7eec92cc0b97376420a71e5bc7/.github/workflows/release.yml#L23C1-L23C27), and it uses Node.js version 12, which isn't on Nixpkgs. I could try to build it with Node.js 16, but that isn't in Nixpkgs either, so I don't think it can be packaged in its current state.

According to [Ben Schattinger himself](https://github.com/lights0123/n-link/issues/22), he has no time to maintain the project. Unfortunately for both of us, I don't think it can be packaged any time soon Here is the package.nix file I ended up with (that doesn't work), if you wanted to make a Nix flake.
```nix
{ mkYarnPackage, fetchYarnDeps, lib, fetchFromGitHub }:
let
  # The only directory marked read-write is the sourceRoot; everything else is
  # read-only for some reason. Remove when this is fixed.
  preConfigure = ''
    chmod +w /build/source --recursive
  '';
  src = fetchFromGitHub {
    owner = "lights0123";
    repo = "n-link";
    rev = "0472908ef4961e7eec92cc0b97376420a71e5bc7";
    hash = "sha256-BL/+hHZZufZyw33boCw+koWJfBUSUeFPLyOv95nmZPM=";
  };
  version = "0.1.6-unstable";
  offlineCache = fetchYarnDeps {
    yarnLock = src + "/yarn.lock";
    hash = "sha256-dzcmrSyttDnSyGz/ii5nVPa/r16ZHFX2Hqx4cHC3iXk=";
  };
  nLinkCore = mkYarnPackage rec {
    inherit src version preConfigure;
    pname = "n-link-core";
    packageJSON = src + "/n-link-core/package.json";
    sourceRoot = src.name + "/n-link-core";
  };
in
mkYarnPackage rec {
  inherit src version preConfigure;
  pname = "n-link";
  packageJSON = src + "/desktop/package.json";
  patchPhase = ''
    substituteInPlace package.json --replace-fail "vue-cli-service tauri:build" \
      "vue-cli-service tauri:build --openssl-legacy-provider"
  '';
  buildPhase = ''
    runHook preBuild
    HOME=$(mktemp -d) yarn --offline tauri:build
    runHook postBuild
  '';
  workspaceDependencies = [ nLinkCore ];
  sourceRoot = src.name + "/desktop";
  doDist = false;
}
```
