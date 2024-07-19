From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: use ninja for build
Date: Fri, 19 Jul 2024 09:50:36 +0000
Message-ID: <327653.rc1684141180@nixpkgs.nixlore.dev>
In-Reply-To: <327653.patch.31d238110c72@nixpkgs.nixlore.dev>
References: <327653@nixpkgs.nixlore.dev> <327653.patch.31d238110c72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327653#discussion_r1684141180
X-GitHub-Login: SuperSandro2000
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

```suggestion
        installShellCompletion --cmd node \
          --bash <($out/bin/node --completion-bash)
```
