From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeNugetSource: Avoid infinite recursion in meta
Date: Sat, 30 Dec 2023 09:04:11 +0000
Message-ID: <277635.c1872487655@nixpkgs.nixlore.dev>
In-Reply-To: <277635@nixpkgs.nixlore.dev>
References: <277635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277635#issuecomment-1872487655
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Urgh meta.licenses never worked anyway. And changing the attribute from `licenses` to `license` explodes with an infinite recursion error again.

```
error: evaluation aborted with the following error message:
  'Failed to evaluate ArchiSteamFarm-5.5.0.11-dependencies-source: «unknown-meta»
  has an invalid meta attrset:
         - key 'meta.licenses' is unrecognized; expected one of:
         ['available', 'badPlatforms', 'branch', 'broken', 'changelog', 'description', 'downloadPage', 'executables', 'homepage', 'hydraPlatforms', 'insecure', 'isBuildPythonPackage', 'isFcitxEngine', 'isGutenprint', 'isHydraChannel', 'isIbusEngine', 'knownVulnerabilities', 'license', 'longDescription', 'mainProgram', 'maintainers', 'maxSilent', 'name', 'outputsToInstall', 'pkgConfigModules', 'platforms', 'position', 'priority', 'schedulingPriority', 'sourceProvenance', 'tag', 'tests', 'timeout', 'unfree', 'unsupported', 'version']
```

I'm thinking of just removing the licenses attribute here completely. The go and rust builders don't set licenses for the dependencies derivation either (for example  `ripgrep.cargoDeps.meta.license` and `go-protobuf.goModules.meta.license` are both unset)
