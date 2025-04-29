From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Tue, 29 Apr 2025 21:19:18 +0000
Message-ID: <399404.c2840274616@nixpkgs.nixlore.dev>
In-Reply-To: <399404@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#issuecomment-2840274616
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I came up with this solution which doesn't even use the yarnBerryConfigHook:
```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  makeWrapper,
  yarn-berry_3,
}:

let
  yarn-berry = yarn-berry_3;
in
stdenv.mkDerivation (finalAttrs: {
  pname = "verdaccio";
  version = "6.1.2";

  src = fetchFromGitHub {
    owner = "verdaccio";
    repo = "verdaccio";
    tag = "v${finalAttrs.version}";
    hash = "sha256-EssvN5HtGI5Hmw4EXetj5nzrkBZAAJGgOx09dlYJzhI=";
  };

  strictDeps = true;

  nativeBuildInputs = [
    makeWrapper
    yarn-berry
  ];

  configurePhase = ''
    runHook preConfigure

    export HOME=$(mktemp -d)
    yarn config set enableTelemetry false

    # all dependencies are vendored in-repo in .yarn/cache
    # we still need to run this because "unplugged packages must be fully materialized on disk to work"
    yarn install

    runHook postConfigure
  '';

  buildPhase = ''
    runHook preBuild
    yarn run build
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p "$out/share"
    cp -r . "$out/share/verdaccio"

    # PnP based pacakges need `yarn node` instead of `node` to run binaries
    makeWrapper ${lib.getExe yarn-berry} "$out/bin/verdaccio" \
      --chdir "$out/share/verdaccio" \
      --add-flags "node ./bin/verdaccio"

    runHook postInstall
  '';
})
```

seems like the main issue was trying to run the binary using `node` instead of `yarn node`, because `node` doesn't respect the .pnp.cjs file.

In this, I just copied everything into `share/verdaccio`, but there may be unnecessary files this way.
