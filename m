From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] checkpointBuildTools: mkCheckpointedBuild -> mkCheckpointBuild
Date: Mon, 08 Jan 2024 17:21:21 +0000
Message-ID: <279487.rc1445039811@nixpkgs.nixlore.dev>
In-Reply-To: <279487.rc1444834032@nixpkgs.nixlore.dev>
References: <279487@nixpkgs.nixlore.dev> <279487.rc1444834032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279487#discussion_r1445039811
X-GitHub-Login: bryango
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

Fixed! I tried very hard to write tests for this, but I couldn't do it; basically, even if any dot file survived, they will be overwritten by the subsequent `rsync` and `patch`. I will mark this as resolved for now, but if you disagree, feel free to un-resolve!
