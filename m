From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Wed, 28 Aug 2024 20:29:08 +0000
Message-ID: <327982.c2316195079@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2316195079
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build `surfer` by itself, which we can use in the main package:

```nix
{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
}:

buildNpmPackage {
  pname = "zen-surfer";
  version = "unstable-2024-08-26";

  src = fetchFromGitHub {
    owner = "zen-browser";
    repo = "surfer";
    rev = "22efae264dcba0afc36426c1b26f2be8f121848b";
    hash = "sha256-5hXOaEchXpaEu6wft/lGZPBHPYklyTQamDKUs81E3p8=";
  };

  # To fix `npm ERR! Your cache folder contains root-owned files`
  makeCacheWritable = true;

  npmDepsHash = "sha256-NGeaxU1LlrmOicL7NeeccXKvGg8pOc/W77e9lrhcx+c=";

  npmFlags = [ "--ignore-scripts" ];

  meta = {
    description = "Simplifying building firefox forks";
    homepage = "https://github.com/zen-browser/surfer";
    license = lib.licenses.mpl20;
    maintainers = [ ];
    mainProgram = "surfer";
    platforms = lib.platforms.all;
  };
}
```
