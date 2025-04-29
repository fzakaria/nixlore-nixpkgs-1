From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Tue, 29 Apr 2025 19:30:24 +0000
Message-ID: <399404.c2840017514@nixpkgs.nixlore.dev>
In-Reply-To: <399404@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#issuecomment-2840017514
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made it use node_modules by editing .yarnrc.yml via `yarn config set`
and then I used `npmHooks.npmInstalHook` to automatically install the files into $out
I also had to add `dontNpmPrune = true`, because it seemed to get stuck at that step. IDK why. Maybe just very very slow.
```nix
  preConfigure = ''
    yarn config set nodeLinker node-modules
  '';

  nativeBuildInputs = [
    nodejs
    yarn-berry
    yarn-berry.yarnBerryConfigHook
    npmHooks.npmInstallHook
  ];

  offlineCache = yarn-berry.fetchYarnBerryDeps {
    inherit (finalAttrs) src;
    hash = "sha256-jzkmDxQtIFMa1LIPcvKKsXIItPntgXTavoWhd5eZWyQ=";
  };

  buildPhase = ''
    runHook preBuild
    yarn run build
    runHook postBuild
  '';

  # this would run npm-specific logic that seems to get stuck
  dontNpmPrune = true;
```

`npmHooks.npmInstallHook` is pretty useful for packaging CLIs otherwise installed via `npm install -g`
