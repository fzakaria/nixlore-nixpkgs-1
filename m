From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkpointBuildTools.prepareCheckpointBuild: stop at `installPhase`
Date: Thu, 14 Mar 2024 06:40:55 +0000
Message-ID: <295594.rc1524309084@nixpkgs.nixlore.dev>
In-Reply-To: <295594.rc1523657604@nixpkgs.nixlore.dev>
References: <295594@nixpkgs.nixlore.dev> <295594.rc1523657604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295594#discussion_r1524309084
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/checkpoint-build.nix b/pkgs/build-support/checkpoint-build.nix
> @@ -53,7 +53,12 @@ rec {
>        mkdir -p $out/outputs
>        cp -r ./* $out/outputs/
>        runHook postCheckpointInstall
> +      unset postPhases

> Should we also unset `preInstallPhases`, `preFixupPhases` and `preDistPhases`?

The `preFixupPhases` and `preDistPhases` should loose their effect as soon as `dontFixup = true;` and `dontDist = true;`.

This can be tested by the new `hello` with `postInstallCheck` set.
