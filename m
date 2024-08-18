From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npmFixupHook: extract from npmInstallHook
Date: Sun, 18 Aug 2024 05:27:47 +0000
Message-ID: <335504.rc1720896899@nixpkgs.nixlore.dev>
In-Reply-To: <335504.patch.1863d764fb0f@nixpkgs.nixlore.dev>
References: <335504@nixpkgs.nixlore.dev> <335504.patch.1863d764fb0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335504#discussion_r1720896899
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
> @@ -43,21 +43,6 @@ npmInstallHook() {
> [...]
> -
> -              exit 1
> -            fi
> -        fi
> -
> -        find node_modules -maxdepth 1 -type d -empty -delete
> -
>          cp -r node_modules "$nodeModulesPath"

Hmm this is a bit worrying - The `installPhase` will run before the `fixupPhase`, and will copy this directory before the fixup happened.. Then, if you won't run `npm prune`, you will always get all of the development dependencies in the `$packageOut/node_modules`... That's probably the reason why the author of this hook saw this part as an nondetachable part of the installation phase.
