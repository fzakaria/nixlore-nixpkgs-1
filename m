From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: use ninja for build
Date: Fri, 19 Jul 2024 10:40:03 +0000
Message-ID: <327653.rc1684191570@nixpkgs.nixlore.dev>
In-Reply-To: <327653.rc1684141180@nixpkgs.nixlore.dev>
References: <327653@nixpkgs.nixlore.dev> <327653.rc1684141180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327653#discussion_r1684191570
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

I don’t agree with your suggestion, e.g. consider
```
% bash -c 'set -e -u -o pipefail; cat <(false); echo exit code: $?'
exit code: 0
```
That is, we don’t want to continue execution if completion generation fails as in the example above.
