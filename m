From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect-failure.sh: fix variabl existence check
Date: Mon, 06 Jan 2025 00:20:20 +0000
Message-ID: <355953.c2571809739@nixpkgs.nixlore.dev>
In-Reply-To: <355953@nixpkgs.nixlore.dev>
References: <355953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355953#issuecomment-2571809739
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this issue myself, I'm surprised it hasn't come up sooner.

Here's a minimal reproducible example:
```nix
{
  nixpkgs ? <nixpkgs>,
  system ? builtins.currentSystem,
  pkgs ? import nixpkgs { inherit system; },
}:
pkgs.testers.testBuildFailure (
  pkgs.runCommandLocal "example" { __structuredAttrs = true; } ''
    exit 1
  ''
)
```
```shell
$ nix-build test.nix

these 2 derivations will be built:
  /nix/store/ws92j8crllvn2rqvcm5ivk4lf9hwgq7n-expect-failure.sh.drv
  /nix/store/z6kan4jnriiizyzcimr6x5xkg4f5s0l4-example.drv

building '/nix/store/ws92j8crllvn2rqvcm5ivk4lf9hwgq7n-expect-failure.sh.drv'...
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Running phase: checkPhase
Running phase: installPhase
no Makefile or custom installPhase, doing nothing
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/h003mggvqn1hjc3lm8k2i7pn7awqkpsz-expect-failure.sh
checking for references to /build/ in /nix/store/h003mggvqn1hjc3lm8k2i7pn7awqkpsz-expect-failure.sh...
patching script interpreter paths in /nix/store/h003mggvqn1hjc3lm8k2i7pn7awqkpsz-expect-failure.sh
building '/nix/store/z6kan4jnriiizyzcimr6x5xkg4f5s0l4-example.drv'...
testBuildFailure: Expecting non-zero exit from builder and args: '/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash' '-e' '/nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh'
original builder: structuredAttrs is enabled
testBuildFailure: Original builder produced exit code: 1
/nix/store/h003mggvqn1hjc3lm8k2i7pn7awqkpsz-expect-failure.sh: line 37: __structuredAttrs: unbound variable

error: builder for '/nix/store/z6kan4jnriiizyzcimr6x5xkg4f5s0l4-example.drv' failed with exit code 1;
       last 4 log lines:
       > testBuildFailure: Expecting non-zero exit from builder and args: '/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash' '-e' '/nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh'
       > original builder: structuredAttrs is enabled
       > testBuildFailure: Original builder produced exit code: 1
       > /nix/store/h003mggvqn1hjc3lm8k2i7pn7awqkpsz-expect-failure.sh: line 37: __structuredAttrs: unbound variable
       For full logs, run 'nix log /nix/store/z6kan4jnriiizyzcimr6x5xkg4f5s0l4-example.drv'.
```
