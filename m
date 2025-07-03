From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging browser extensions?
Date: Thu, 03 Jul 2025 06:47:09 +0000
Message-ID: <421408.c3031072306@nixpkgs.nixlore.dev>
In-Reply-To: <421408@nixpkgs.nixlore.dev>
References: <421408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421408#issuecomment-3031072306
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even for those third parties, from looking at it, it's still not quite there yet since it's only for firefox and even then, it uses the xpi provided files instead of building them from source.

Something like this(which works)

```nix
{
  fetchFromGitHub,
  fetchYarnDeps,
  lib,
  nodejs,
  stdenvNoCC,
  yarnBuildHook,
  yarnConfigHook,
  zip,
}:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "SevenTV";
  version = "3.1.6";

  src = fetchFromGitHub {
    owner = "SevenTV";
    repo = "Extension";
    tag = "v${finalAttrs.version}";
    hash = "sha256-ZX+QplnGeGlA8PymFcygTIzJTxYbV+VQCSVWrSqG/CY=";
  };

  yarnOfflineCache = fetchYarnDeps {
    yarnLock = finalAttrs.src + "/yarn.lock";
    hash = "sha256-1hcg8UNmt087D+CvOEZiOiYABY9r3SG62S5GimweQk4=";
  };

  nativeBuildInputs = [
    nodejs
    yarnBuildHook
    yarnConfigHook
    zip
  ];

  env = {
    MV2 = "true";
    MOZILLA_ID = "moz-addon-prod@7tv.app";
  };

  postUnpack = ''
    substituteInPlace source/.env.dev \
    --replace-fail "NODE_ENV=development" ""

    substituteInPlace source/.env.production \
    --replace-fail "NODE_ENV=production" ""
  '';

  yarnBuildScript = "build:prod";

  installPhase = ''
    runHook preInstall

    cd dist
    zip -rvX SevenTV.xpi *
    install -Dm400 SevenTV.xpi -t $out

    runHook postInstall
  '';

})
```
