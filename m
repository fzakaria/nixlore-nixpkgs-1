From: "seanrmurphy" <seanrmurphy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Tue, 02 Jul 2024 08:41:20 +0000
Message-ID: <322573.c2202334228@nixpkgs.nixlore.dev>
In-Reply-To: <322573@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#issuecomment-2202334228
X-GitHub-Login: seanrmurphy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> issues with pnpm monorepo, looking at suggestions from #316908 which may have a path forward

I was looking at this a week or two ago - this is what I've come up with - this resulted in a successful `wrangler` build but when I tried to run it the paths in the script were not correct and it prob didn't know where to look for all `pnpm` dependencies - I guess they should somehow also be copied to `$out` somewhere. It's not working yet, but it might be helpful:

```
{
  lib,
  stdenv,
  fetchFromGitHub,
  pnpm_9,
  nodejs,
  npmHooks,
  writeScriptBin,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "wrangler";
  version = "3.62.0";

  src = fetchFromGitHub {
    owner = "cloudflare";
    repo = "workers-sdk";
    rev = "wrangler@${finalAttrs.version}";
    hash = "sha256-/4iIkvSn85fkRggmIha2kRlW0MEwvzy0ZAmIb8+LpZQ=";
  };

  nativeBuildInputs = [
    nodejs
    pnpm_9.configHook
  ];

  pnpmDeps = pnpm_9.fetchDeps {
    inherit (finalAttrs) pname version src;
    hash = "sha256-aTTaiGXm1WYwmy+ljUC9yO3qtvN20SA+24T83dWYrI0=";
  };

  # @cloudflare/vitest-pool-workers wanted to run a server as part of the build process 
  # so I simply removed it 
  postBuild = ''
    rm -fr packages/vitest-pool-workers
    NODE_ENV="production" pnpm run build
  '';

  # this does install what gets executed, but it has a lot of dependencies on stuff which was 
  # imported so it does not work as is...
  # there seem to be a couple of issues:
  # 1. the path which is used during the build process seems to be part of the executable - sigh
  # 2. the pnpm stuff which was pulled in during the build process is not put anywhere...
  installPhase = ''
    #find . -name wrangler -print
    runHook preInstall
    mkdir -p $out/bin
    cp -r node_modules/.pnpm/node_modules/.bin/* $out/bin
  '';

})
```
