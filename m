From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add devcontainer CLI
Date: Wed, 27 Dec 2023 14:11:21 +0000
Message-ID: <276208.c1870342389@nixpkgs.nixlore.dev>
In-Reply-To: <276208@nixpkgs.nixlore.dev>
References: <276208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276208#issuecomment-1870342389
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Janik-Haag wouldn't it be better to use (for this specific case) `mkYarnPackage` instead of adding it to the `nodePackages`? I ask this because this is a CLI application that could be added to the packages list as usual, and because there has been an effort of using `buildNpmPackage` and `mkYarnPackage` instead.

@joshspicer I was able to build it by pulling from source:
```
{ lib
, mkYarnPackage
, fetchFromGitHub
, fetchYarnDeps
}:

mkYarnPackage rec {
  pname = "devcontainers";
  version = "0.55.0";

  src = fetchFromGitHub {
    owner = "devcontainers";
    repo = "cli";
    rev = "v${version}";
    hash = "sha256-NrN9q8pa9MQWea1MOyQYZMudf1byEX44rgYqiK8qYnQ=";
  };

  yarnLock = "${src}/yarn.lock";
  packageJSON = ./package.json;

  offlineCache = fetchYarnDeps {
    inherit yarnLock;
    hash = "sha256-puKgUp24IdbAKaBayFxVgIiS4vZHSMVjC+WdUS7yvbs=";
  };

  buildPhase = ''
    runHook preBuild

    yarn --offline compile-prod

    runHook postBuild
  '';

}
```

I didn't add the `meta` part, and it needs the `package.json` committed to nixpkgs. But can you please check if it works for you?
