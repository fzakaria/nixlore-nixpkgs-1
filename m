From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] checkpointBuildTools: mkCheckpointedBuild -> mkCheckpointBuild
Date: Mon, 08 Jan 2024 15:30:34 +0000
Message-ID: <279487.rc1444834032@nixpkgs.nixlore.dev>
In-Reply-To: <279487.patch.d7253bea6d73@nixpkgs.nixlore.dev>
References: <279487@nixpkgs.nixlore.dev> <279487.patch.d7253bea6d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279487#discussion_r1444834032
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/checkpoint-build.nix b/pkgs/build-support/checkpoint-build.nix
> @@ -44,26 +57,27 @@ rec {
> [...]
> +      sourceDifferencePatchFile=$(${mktemp}/bin/mktemp)
> +      diff -ur ${checkpointArtifacts}/sources ./ > "$sourceDifferencePatchFile"
>        set -e
> -      shopt -s extglob dotglob
> -      rm -r !("sourceDifference.patch")
> -      ${pkgs.rsync}/bin/rsync -cutU --chown=$USER:$USER --chmod=+w -r ${previousBuildArtifacts}/outputs/* .
> -      patch -p 1 -i sourceDifference.patch
> +      rm -r *

I think `dotglob` should still be used, otherwise the `rm` won't remove dotfiles. A test for this would be good.
