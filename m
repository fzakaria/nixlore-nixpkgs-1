From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkpointBuildTools.prepareCheckpointBuild: stop at `installPhase`
Date: Wed, 13 Mar 2024 17:25:48 +0000
Message-ID: <295594.rc1523657604@nixpkgs.nixlore.dev>
In-Reply-To: <295594.patch.5010678492ed@nixpkgs.nixlore.dev>
References: <295594@nixpkgs.nixlore.dev> <295594.patch.5010678492ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295594#discussion_r1523657604
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/checkpoint-build.nix b/pkgs/build-support/checkpoint-build.nix
> @@ -53,7 +53,12 @@ rec {
>        mkdir -p $out/outputs
>        cp -r ./* $out/outputs/
>        runHook postCheckpointInstall
> +      unset postPhases

Should we also unset `preInstallPhases`, `preFixupPhases` and `preDistPhases`?
