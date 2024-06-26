From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Attempting to build an npm package with no dependencies panics
Date: Wed, 26 Jun 2024 18:34:53 +0000
Message-ID: <322713.c2192393176@nixpkgs.nixlore.dev>
In-Reply-To: <322713@nixpkgs.nixlore.dev>
References: <322713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322713#issuecomment-2192393176
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flake for reproduction:

```
# Inspired by pkgs/applications/editors/uivonim/default.nix
# and pkgs/by-name/in/indiepass-desktop/package.nix
{ lib, buildNpmPackage, fetchFromGitHub, electron }:

buildNpmPackage rec {
  pname = "ogatak";
  version = "2.0.7";

  src = fetchFromGitHub {
    owner = "rooklift";
    repo = "ogatak";
    rev = "v${version}";
    sha256 = "sha256-hBNfr620bI9snomEhTWsJEBXmqu4ihkA1bqzpq8fIHw=";
  };

  npmDepsHash = "sha256-bO8BbID9TyObs88ubY0yfjUi2zV3wvBTmOC3/90UDSM=";

  # Useful for debugging, just run "nix-shell" and then "electron ."
  nativeBuildInputs = [
    electron
  ];

  # Otherwise it will try to run a build phase (via npm build) that we don't have or need, with an error:
  # Missing script: "build"
  # This method is used in pkgs/by-name/in/indiepass-desktop/package.nix
  dontNpmBuild = true;

  # Needed, otherwise you will get an error:
  # RequestError: getaddrinfo EAI_AGAIN github.com
  env = {
    ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
  };

  postPatch = ''
    mv src/{*,.*} .
    rmdir src/
    export RUST_BACKTRACE=1
  '';

  forceEmptyCache = true;
  
  postInstall = ''
    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
      --add-flags $out/lib/node_modules/${pname}/main.js
  '';

}
```
