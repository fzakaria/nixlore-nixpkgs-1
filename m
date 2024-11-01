From: "petertriho" <petertriho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-lsp: init at 1.0.8-1
Date: Fri, 01 Nov 2024 09:41:22 +0000
Message-ID: <330996.rc1825638533@nixpkgs.nixlore.dev>
In-Reply-To: <330996.rc1825628063@nixpkgs.nixlore.dev>
References: <330996@nixpkgs.nixlore.dev> <330996.rc1825628063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330996#discussion_r1825638533
X-GitHub-Login: petertriho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish-lsp/package.nix b/pkgs/by-name/fi/fish-lsp/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    yarnConfigHook
> +    npmHooks.npmInstallHook
> +    nodejs
> +    installShellFiles
> +    makeWrapper
> +    # fish-lsp dependencies
> +    fish
> +    which

Hi @Scrumplex,

Thank you for having look at the PR. Definitely need it for build time. I think they may be required for runtime as well.

- `fish` is required for the `sh:build-wasm` script which runs https://github.com/ndonfris/fish-lsp/blob/master/scripts/build-fish-wasm.fish
Error without `fish`
```
> Running phase: buildPhase
       > Executing yarnBuildHook
       > yarn run v1.22.22
       > $ run-s sh:build-time sh:build-wasm
       > warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
       > $ fish ./scripts/build-time.fish
       > /bin/sh: fish: not found
       > error Command failed with exit code 127.
       > info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
       > ERROR: "sh:build-time" exited with 127.
       > error Command failed with exit code 1.
```
- `which` is required to generate the completion. See https://github.com/ndonfris/fish-lsp/blob/master/src/utils/builtins.ts (`findShell` spawns `which fish`)
Error without `which`
```
       > Running phase: installPhase
       > /bin/sh: which: not found
       > /nix/store/aam03bwd19cadd1ad6qw26gr7h7hkh7m-fish-lsp-unstable-2024-07-26/share/fish-lsp/out/utils/builtins.js:88
       >     return result.stdout.toString().split('\n');
       >                          ^
       >
       > TypeError: Cannot read properties of null (reading 'toString')
       >     at createFunctionNamesList (/nix/store/aam03bwd19cadd1ad6qw26gr7h7hkh7m-fish-lsp-unstable-2024-07-26/share/fish-lsp/out/utils/builtins.js:88:26)
       >     at Object.<anonymous> (/nix/store/aam03bwd19cadd1ad6qw26gr7h7hkh7m-fish-lsp-unstable-2024-07-26/share/fish-lsp/out/utils/builtins.js:90:29)
       >     at Module._compile (node:internal/modules/cjs/loader:1469:14)
       >     at Module._extensions..js (node:internal/modules/cjs/loader:1548:10)
       >     at Module.load (node:internal/modules/cjs/loader:1288:32)
       >     at Module._load (node:internal/modules/cjs/loader:1104:12)
       >     at Module.require (node:internal/modules/cjs/loader:1311:19)
       >     at require (node:internal/modules/helpers:179:18)
       >     at Object.<anonymous> (/nix/store/aam03bwd19cadd1ad6qw26gr7h7hkh7m-fish-lsp-unstable-2024-07-26/share/fish-lsp/out/utils/translation.js:38:20)
       >     at Module._compile (node:internal/modules/cjs/loader:1469:14)
       >
       > Node.js v20.17.0
       > installShellCompletion: installed shell completion file `/nix/store/aam03bwd19cadd1ad6qw26gr7h7hkh7m-fish-lsp-unstable-2024-07-26/share/fish/vendor_completions.d/fish-lsp.fish' does not exist or has zero size
```
