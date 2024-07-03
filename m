From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Create yarnBuildHook and yarnConfigHook
Date: Wed, 03 Jul 2024 16:36:54 +0000
Message-ID: <318015.c2206765706@nixpkgs.nixlore.dev>
In-Reply-To: <318015@nixpkgs.nixlore.dev>
References: <318015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318015#issuecomment-2206765706
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so `nixpkgs-review` appeared to be to intensive for me to run, so I ran this command:
```sh
git log --oneline pkg/yarnConfigHook~20..HEAD | awk -F"[: ]" '{print $2}' | grep -v -E '(yarn|doc|koodo-reader|kuro)' | while read p; do
echo @@@@ comparing "$p"
myOutpath=$(nix build --print-out-paths github:nixos/nixpkgs/nixos-unstable#"$p")
if [[ -z "$myOutpath" ]]; then
	echo "build was not successful even on nixos-unstable branch"
else
	diff --recursive $(nix build --print-out-paths .\#"$p") "$myOutpath" > "$p.dirdiff"
fi
done
```
Note I filtered out `koodo-reader` and `kuro` which from some reason triggered a certain electron rebuild (which takes way too long). Here is my observations from reading all of the `dirdiff.*` files:

#### `codefresh`

Had a seemingly significant diff:
```
diff '--color=auto' --recursive --ignore-all-space /nix/store/mar5mw3ya4dhrpl34a17hz5nagc4f0xf-codefresh-0.87.3/bin/codefresh /nix/store/2qf2nc9aqsaymmi2mszxl21lfi0q8hr8-codefresh-0.87.3/bin/codefresh
1,2c1,24
< #! /nix/store/agkxax48k35wdmkhmmija2i2sxg8i7ny-bash-5.2p26/bin/bash -e
< exec "/nix/store/74a6mmrgxzcg9axl1gmdz3j2y1bjd13f-nodejs-20.12.2/bin/node"  /nix/store/mar5mw3ya4dhrpl34a17hz5nagc4f0xf-codefresh-0.87.3/lib/node_modules/codefresh/lib/interface/cli/codefresh "$@" 
---
> #!/nix/store/74a6mmrgxzcg9axl1gmdz3j2y1bjd13f-nodejs-20.12.2/bin/node
> 
> const Output = require('../../output/Output');
> 
> process.on('uncaughtException', (err) => {
>     Output.printError(err);
>     process.exit(1);
> });
> 
> process.on('unhandledRejection', (err) => {
>     Output.printError(err);
>     process.exit(1);
> });
> 
> if (process.argv.includes('--get-yargs-completions')) {
>     const completionInterface = require('./completion');
>     completionInterface().argv; // eslint-disable-line
> } else {
>     const { startCommandLine } = require('./commad-line-interface');
>     startCommandLine().catch((err) => {
>         Output.printError(err);
>         process.exit(1);
>     });
> }
Only in /nix/store/mar5mw3ya4dhrpl34a17hz5nagc4f0xf-codefresh-0.87.3: lib
Only in /nix/store/2qf2nc9aqsaymmi2mszxl21lfi0q8hr8-codefresh-0.87.3: libexec
```
But it is due to how `npmHooks.npmInstallHook` wraps the final executable differently from `mkYarnPackage`, so I think this is OK - the file `/nix/store/mar5mw3ya4dhrpl34a17hz5nagc4f0xf-codefresh-0.87.3/lib/node_modules/codefresh/lib/interface/cli/codefresh` has the contents that are in `bin/codefresh`. It also launches fine.

#### `powerdns`

From some reason the new build puts a certain font file in different formats in `$out/share/powerdnsadmin/static/fonts`. I tried and I didn't manage to figure out what is that. For sure it is harmless. No other differences were found (besides wrapping related differences).

#### `spectral-language-server`:
```
diff '--color=auto' --recursive --ignore-all-space /nix/store/gzcdh2sw225nyw4j52pfc6qa3b79r66h-spectral-language-server-1.0.8-unstable-2023-06-06/dist/spectral-language-server/src/notifications.d.ts /nix/store/w616n7yxghjg2jpq5g4a2sxn0vyc3aa0-spectral-language-server-1.0.8-unstable-2023-06-06/dist/spectral-language-server/src/notifications.d.ts
4c4
<     const type: NotificationType<StartWatcherParams, void>;
---
>     const type: any;
```
I launched (with `--stdio` argument) it and it seems OK.

#### `xplorer`

There is a binary difference in the main `$out/bin/xplorer` file, but I launched both the one from `nixos-unstable` and this one and it behaved the same (a bit buggy but that's not related to this PR).

#### `postlight-parser`

Similar differences to `codefresh` so it seems, but a bit more extensive. I tested it and it seems to work OK.

#### `zammad`

Very big diff, and I tested `zammad.passthru.tests` and all kind of errors appeared. This package is very complex so I think I'll pass on modifying it. I will keep though the commit preceding to it that might help in the future.

#### `kuro`

Didn't test a diff, but I can at least check that it builds (I'll let ofborg do the intensive build):

@ofborg build kuro

#### `koodo-reader`

Same as above:

@ofborg build koodo-reader

## Summary

To make this PR fully ready to merge, we only have to wait for the above 2 ofborg builds. Other then that, we'd be happy for a review because the diff is pretty big.
