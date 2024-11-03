From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add a checkPhase in the wrapper
Date: Sun, 03 Nov 2024 16:41:08 +0000
Message-ID: <352727.c2453490867@nixpkgs.nixlore.dev>
In-Reply-To: <352727@nixpkgs.nixlore.dev>
References: <352727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352727#issuecomment-2453490867
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MattSturgeon thanks for the [pkgs.testers.testBuildFailure](https://nixos.org/manual/nixpkgs/unstable/#tester-testBuildFailure) tip.
I've tried to use it but seems like it doesn't like the __structuredAttrs check because of shell hardening.
 ```
$ nix-build -A neovim.tests.failed_check
these 2 derivations will be built:
  /nix/store/1w8g4rcvzazrz1zlk657gclnpavn5h6q-init.lua.drv
  /nix/store/8wz4lh3a825mvfa40miadpzcnmlrarf5-neovim-0.10.2.drv
building '/nix/store/1w8g4rcvzazrz1zlk657gclnpavn5h6q-init.lua.drv'...
building '/nix/store/8wz4lh3a825mvfa40miadpzcnmlrarf5-neovim-0.10.2.drv'...
testBuildFailure: Expecting non-zero exit from builder and args: '/nix/store/mm0pa3z7kk6jh1i9rkxqxjqmd8h1qpxf-bash-5.2p37/bin/bash' '-e' '/nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh'
original builder: structuredAttrs is enabled
original builder: Running phase: patchPhase
original builder: @nix { "action": "setPhase", "phase": "patchPhase" }
original builder: Running phase: updateAutotoolsGnuConfigScriptsPhase
original builder: @nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
original builder: Running phase: configurePhase
original builder: @nix { "action": "setPhase", "phase": "configurePhase" }
....
       > original builder: _addToLuaPath called for dir /nix/store/j7065pwakq2f2nrshwi5c6qh7fnqg3d0-vim-pack-dir
       > original builder: LUA_PATH towards the end of packdir: ;;
       > original builder: Running phase: checkPhase
       > original builder: @nix { "action": "setPhase", "phase": "checkPhase" }
       > original builder: Error detected while processing /nix/store/bx0dbsfnnkg94yaarw9livpwxk49anvg-init.lua:
       > testBuildFailure: Original builder produced exit code: 1
       > /nix/store/ms79njxnpys354nc5n9v27qh4i5g1gjj-expect-failure.sh: line 37: __structuredAttrs: unbound variable
       For full logs, run 'nix log /nix/store/8wz4lh3a825mvfa40miadpzcnmlrarf5-neovim-0.10.2.drv'.
       
```
@Artturin seems like you touched expect-failure.sh  last. Is it because of `set -u` ? 
  should ` if [ -n "$__structuredAttrs" ]; then` be `if [ -v "__structuredAttrs" ]; then` instead ? I tried and it seems to work until I get to 
  ```
          echo "${!outputs[*]}"
```
which fails with 
```
       > original builder: @nix { "action": "setPhase", "phase": "checkPhase" }
       > original builder: Error detected while processing /nix/store/bx0dbsfnnkg94yaarw9livpwxk49anvg-init.lua:
       > testBuildFailure: Original builder produced exit code: 1
       > /nix/store/gb8s8251da5zap4d1rxlpiv37skim3gm-expect-failure.sh: line 40: outputs: unbound variable
```
Should I wrap the call in 
```
runCommand "example" {
  failed = testers.testBuildFailure (....
} ''
  grep -F 'failing though' $failed/testBuildFailure.log
  [[ 3 = $(cat $failed/testBuildFailure.exit) ]]
  touch $out
''
```
as presented in the doc ?
