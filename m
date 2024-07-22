From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: use ninja for build
Date: Mon, 22 Jul 2024 14:41:49 +0000
Message-ID: <327653.rc1686675402@nixpkgs.nixlore.dev>
In-Reply-To: <327653.rc1684141180@nixpkgs.nixlore.dev>
References: <327653@nixpkgs.nixlore.dev> <327653.rc1684141180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327653#discussion_r1686675402
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -207,12 +311,12 @@ let
> [...]
>        HOST_PATH=$out/bin patchShebangs --host $out
>  
> -      ${lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> -        $out/bin/${self.meta.mainProgram} --completion-bash > ${self.meta.mainProgram}.bash
> -        installShellCompletion ${self.meta.mainProgram}.bash
> +      ${lib.optionalString canExecute ''
> +        $out/bin/node --completion-bash > node.bash
> +        installShellCompletion node.bash

@SuperSandro2000, yes, but it doesn’t fail if the completion generation fails halfway through (i.e. writes at least one byte to the output). We shouldn’t be ignoring non-zero exit codes without a reason. I’m fine with your suggestion _if_ there was a way to tell Bash to actually errexit in this case, but alas there is none I’m aware of.

Even correctness and reproducibility aside, installShellCompletion has the same logic internally: write to file, copy this file to the shell-specific location. Using a named pipe just adds an unnecessary level of indirection.

https://github.com/NixOS/nixpkgs/blob/e4eb1c74f532917351fdfd6520f0fbb017159509/pkgs/build-support/setup-hooks/install-shell-files.sh#L215-L226

For example,
```
$ bash -c '
  set -e -u -o pipefail
  shopt -s inherit_errexit
  cat >fake-out <(echo oh no fatal error; false)
  test -s fake-out
  echo "success (exit code $?)"
'
success (exit code 0)
```
Notice that `echo oh no fatal error; false` fails, but does write some data to the output. The outer script still succeeds even with `errexit` and `inherit_errexit`.
