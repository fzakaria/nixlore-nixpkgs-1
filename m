From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] singularity-tools: miscellaneous fixes
Date: Sat, 10 Aug 2024 02:20:56 +0000
Message-ID: <332437.rc1712488770@nixpkgs.nixlore.dev>
In-Reply-To: <332437.rc1712428150@nixpkgs.nixlore.dev>
References: <332437@nixpkgs.nixlore.dev> <332437.rc1712428150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332437#discussion_r1712488770
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
> @@ -105,14 +122,14 @@ rec {
>  
>              # Create runScript and link shell
>              if [ ! -e bin/sh ]; then
> -              ln -s ${runtimeShell} bin/sh
> +              ln -s ${lib.getExe bashInteractive} bin/sh

`runtimeShell` is provided by `runtimeShellPackage` (i.e., `bash`). Current implementation links `runtimeShell` to container's `/bin/sh`, which is then executed by `runscript`.

When calling `apptainer run` or `singularity run`, it executes `runscript` and starts a (supposedly) interactive session. Due to the lack of line-editing functionality of the non-interacive `bash`, control characters, including arrow keys, are not handled correctly.

This change solves this problem by linking to `/bin/sh` `bashInteractive` instead, the way NixOS does by default.

You can see the difference by running

```sh
apptainer run "$(nix-build -A apptainer.tests.image-hello-cowsay)"
```

Before and after this change.
