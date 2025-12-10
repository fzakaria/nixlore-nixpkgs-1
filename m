From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] feat(node-packages): verdaccio
Date: Wed, 10 Dec 2025 08:31:09 +0000
Message-ID: <398441.c3635945077@nixpkgs.nixlore.dev>
In-Reply-To: <398441@nixpkgs.nixlore.dev>
References: <398441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398441#issuecomment-3635945077
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, the way I added the plugins partly worked. It worked for the new plugins I added, but then Verdaccio could not find its embedded plugins. I solved this by 1/ updating to 6.2.4 to be able to get the `node_modules` path and 2/ add that `node_modules` path to the `symlinkJoin`:

```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  yarn-berry_4,
  makeWrapper,
}:
let
  yarn-berry = yarn-berry_4;
in

stdenv.mkDerivation (
  finalAttrs:
  let
    src = fetchFromGitHub {
      owner = "verdaccio";
      repo = finalAttrs.pname;
      rev = "v${finalAttrs.version}";
      hash = "sha256-uL2Gc0LgNJF/n6gvHw6ddIzh5XI8F7+BFSshx9jSiuI=";
    };

    missing-hashes = stdenv.mkDerivation {
      pname = "verdaccio-missing-hashes";
      version = "v${finalAttrs.version}";
      inherit src;
      nativeBuildInputs = [
        yarn-berry.yarn-berry-fetcher
      ];
      buildPhase = ''
        mkdir $out
        yarn-berry-fetcher missing-hashes yarn.lock > $out/missing-hashes.json
      '';
      outputHashAlgo = "sha256";
      outputHashMode = "recursive";
      outputHash = "sha256-D6WEwx+LLfN5eveolXOkH+etJnwtWJjJj9rzsF0XsIU=";
    };
  in
  {
    pname = "verdaccio";
    version = "6.2.4";

    inherit src;

    nativeBuildInputs = [
      makeWrapper
      yarn-berry
      yarn-berry.yarnBerryConfigHook
    ];

    missingHashes = "${missing-hashes}/missing-hashes.json";
    offlineCache = yarn-berry.fetchYarnBerryDeps {
      inherit (finalAttrs) src missingHashes;
      hash = "sha256-fb74sE+2kstSrTOnwHvj34nrQ+hckkTQdOVJze6qcEY=";
    };

    buildPhase = ''
      runHook preBuild

      yarn install
      yarn run build

      runHook postBuild
    '';

    installPhase = ''
      runHook preInstall

      mkdir -p $out/share
      cp -r . $out/share/verdaccio

       # PnP based packages need `yarn node` instead of `node` to run binaries
      makeWrapper ${lib.getExe yarn-berry} "$out/bin/verdaccio" \
        --chdir "$out/share/verdaccio" \
        --add-flags "node ./bin/verdaccio"

      runHook postInstall
    '';

    meta = with lib; {
      description = "A simple, zero-config-required local private npm registry";
      longDescription = ''
        Verdaccio is a simple, zero-config-required local private npm registry. No need for an entire database just to get started! Verdaccio comes out of the box with its own tiny database, and the ability to proxy other registries (eg. npmjs.org), caching the downloaded modules along the way. For those looking to extend their storage capabilities, Verdaccio supports various community-made plugins to hook into services such as Amazon's s3, Google Cloud Storage or create your own plugin.
      '';
      homepage = "https://verdaccio.org";
      license = licenses.mit;
    };
  }
)
```

And:

```nix
services.verdaccio.plugins = pkgs.symlinkJoin {
  name = "verdaccio-plugins";
  paths = [
    "${pkgs.verdaccio}/share/verdaccio/node_modules"
    pkgs.verdaccioPlugins.openIDConnect
  ];
};
```

To be honest, I still couldn't quite get OIDC plugin to work but I'm not sure why yet.
