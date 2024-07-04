From: "gungun974" <gungun974@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish-lsp: init at 1.0.7
Date: Thu, 04 Jul 2024 08:50:55 +0000
Message-ID: <320463.c2208447948@nixpkgs.nixlore.dev>
In-Reply-To: <320463@nixpkgs.nixlore.dev>
References: <320463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320463#issuecomment-2208447948
X-GitHub-Login: gungun974
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gungun974 I managed to get `fish-lsp` to work with this following (and using `mkYarnPackage`). I'm a total nix noob so I'm not too sure if this is correct
> 
> ```
>   fish-lsp = pkgs.mkYarnPackage rec {
>     pname = "fish-lsp";
>     version = "1.0.7";
>     src = pkgs.fetchFromGitHub {
>       owner = "ndonfris";
>       repo = pname;
>       rev = "v${version}";
>       sha256 = "sha256-Np7ELQxHqSnkzVkASYSyO9cTiO1yrakDuK88kkACNAI=";
>     };
>     offlineCache = pkgs.fetchYarnDeps {
>       yarnLock = src + "/yarn.lock";
>       hash = "sha256-hmaLWO1Sj+2VujrGD2A+COfVE2D+tCnxyojjq1512K4=";
>     };
>     nativeBuildInputs = [
>       pkgs.fish
>       pkgs.fixup-yarn-lock
>       pkgs.nodejs
>       pkgs.yarn
>     ];
>     buildPhase = ''
>       runHook preBuild
>       wasm_file=$(find node_modules -type f -a -name tree-sitter-fish.wasm)
>       cp -f $wasm_file ./deps/fish-lsp
>       yarn run sh:build-time
>       yarn --offline compile
>       yarn run sh:relink
>       # yarn run sh:build-completions
>       runHook postBuild
>     '';
>   };
> ```

Well that cleaner than me and your derivation works in my test environment.

I'm happy someone has found a better solution but I'm also embarrassed since I don't know what to do now XD

I could just scrap my version and use your (which is better) but that work will not be mine and I don't want to steal from you.
